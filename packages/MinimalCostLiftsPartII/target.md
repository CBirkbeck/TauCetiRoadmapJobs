Verdict: part-ii
Name: MinimalCostLiftsPartII
Base: MinimalCostLifts
Owner: none

# Minimal cost lifts, Part II: leakage between points of views, descent of cut maps, moves and the action of automorphisms, drops of precision, and the refinement of a view with its drop

Filed as board issue #45557. The design reads the whole filed text in
`packages/MinimalCostLiftsPartII/filed.md`. This brief gives the verdict. It binds the design to
the conventions C1–C9 and to the general statement G1 below. The report
(`reports/TARGET-MinimalCostLiftsPartII.md`) records the searches and the checks.

The most important items:
- **C1.** Three open targets cite this part by its filed numbers, clause letters and the sub-items
  (1)–(6) of §1(b): SimultaneousTranslatedFlagsPartV, SimultaneousTranslatedFlagsPartVI and
  SimultaneousVerticalRestrictionPartII (Consumers). Keep every one readable. Section §k becomes
  1.k, and the letters and sub-items stay.
- **C2.** The filing cites the HyperfiniteLengthCategories family by its short form §n. The
  family's designs number their sections L.n. Cite the heading ids through the table in C2.
- **C4.** The library defines leak_f(p, q), f_*(p) and drop(x) through a chosen representing flag
  (`lift_raw.choose`, and `Classical` with `choose` for drop). The design defines each one by its
  characterising property, which the filed independence clauses supply.
- **C6.** Two locator corrections in the filed routes. With them, RestrictionToSynchronizedIntervals
  supplies only its §2, embeddings and isomorphisms of arena objects.
- **G1.** §3 (drops of precision) holds for pair-law cones over any monotone ring homomorphism from
  a convex subring of an ordered field. This general form is a final target beside the filed §3,
  and it is the statement `Suggested.lean` can make at the pins.
- **R1.** Every supplier is still on the board: Part I is a claimed target with no triage yet,
  RestrictionToSynchronizedIntervals is an open design, and the HyperfiniteLengthCategories designs
  are on the board. No supplier is on main.

| Roadmap | State on the board | Relation to this part |
| --- | --- | --- |
| MinimalCostLifts (Part I) | target #45556, claimed, no triage file yet | base; supplier of §1 only |
| HyperfiniteLengthCategories, Parts II–VI | designs on the board, in the merge order | suppliers |
| RestrictionToSynchronizedIntervals (Part I) | design job #43245 open; triage on board main | supplier of §2 only (C6) |
| SimultaneousTranslatedFlagsPartV | target #46648, available | consumer |
| SimultaneousTranslatedFlagsPartVI | target #46808, available | consumer |
| SimultaneousVerticalRestrictionPartII | target #46287, available | consumer |

## Scope

**Why `part-ii`.**
- The filing calls this entry Part II of the two-part roadmap MinimalCostLifts. Part I is
  MinimalCostLifts (#45556). This part continues Part I's calculus of points of views: Part I §1
  defines readings and representing flags, and every section here rests on Part I §1.
- The direction is one-way. I read the whole Part I filing (issue #45556): none of its seven
  sections uses leakage between points, descent, moves of views, act, drops or refine. Its §4
  (coupled automorphisms) concerns automorphisms of arena objects in general, which is
  RestrictionToSynchronizedIntervals §2(c), not the act of this §2(d). So Part I supplies this
  part, and this part supplies Part I nothing.
- The family's other triages make the first part the Base of every later part
  (HyperfiniteLengthCategories, RestrictionToSynchronizedIntervals and others).
- The filed name fits. It is used nowhere: not on main, not in an open roadmap pull request, not
  on the board.

**No merge.** Part I (#45556) is the only open target or design that plans the same objects
(views, readings, representing flags). Its sections §§1–7 and this part's §§1–4 do not overlap,
so a merge would join two disjoint plans. The board's other open entries share words with this
part but plan other objects. Examples are SwitchActivationAndDetectionPartII (its own Leakage
predicate), QuadraticDistanceLattices (abstract L² lattices) and CalibrationOfShiftedHeight
(approximation in an arena). The report lists the comparisons.

**Not a duplicate.** I searched main and all open roadmap pull requests. Searches for the objects
(drops of precision, cut isometries, joint units, refinement of a view, the five library files)
found nothing. The HyperfiniteLengthCategories designs treat the neighbouring library files:
Part VI has RC/Flags/{View, Receipt, VolView} and Part IV has F/Leakage and F/Move. None of them
treats RC/Flags/{ViewLeak, Descend, ViewMove, Drop, Refine}. RestrictionToSynchronizedIntervals
§2 has RC/Flags/Iso, the notions this part applies. The pinned Mathlib and Tau Ceti have no
arenas, views or length categories. Mathlib has `MulAction`, the form of §2(d)'s action.

**What the roadmap owns.** One layer, the further calculus of points of views:
- §1, leakage between points of views. The joint view J(V, W) (the carrier of V with the larger
  unit), leak_f(p, q) ∈ R_g as the reading of the flag leakage, its independence of the
  representatives and its legality, and the rules (1)–(6).
- §2, descent of cut maps and its consequences. Descent of a cut map between views of two length
  categories, the induced map f_* on points, cut isometries and the embedding f_*, move(u) for an
  isomorphism of carriers with equal units, its leakage identities and richness, and the action
  act of Aut(carrier V) on Pt(V).
- §3, drops of precision on arbitrary arenas. Tracking a ∈ R_h of b ∈ R_g, points fitting a
  scale, drops δ, and the calculus of §3(c). G1 is the general form.
- §4, the refinement refine(V) of a view at a finer scale h, the clipping lemma §4(b) on any
  arena, the drop drop : Pt(refine V) → Pt(V), and its compatibility with leakage, moves and act.

**What it leaves to others.** It restates none of the following, and cites each by section:
- readings and representing flags: Part I §1;
- arenas, their derived operations, boxes, owe, tail and d₁, the arena of views and projection:
  HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5–2.7 and 3.9;
- flags, cut maps, moves of flags, layer integrals, over, leak_f of flags, feed, charts, fitting
  and points of a chart: HyperfiniteLengthCategoriesPartIV;
- subobjects, dim, D, maps, graphs and isomorphisms: HyperfiniteLengthCategoriesPartIII;
- scales, moderate and tiny elements, R_g, val, res, legal extrema and the cap mesh:
  HyperfiniteLengthCategoriesPartII;
- petit and rich families, wealth, rich flags and rich chart points:
  HyperfiniteLengthCategoriesPartV;
- testable types and legality: HyperfiniteLengthCategories;
- embeddings and isomorphisms of arena objects: RestrictionToSynchronizedIntervals §2(b), (c).

It requests no addition, as filed. Nothing it states is stated in a supplier (C9 and the report).

### Conventions (binding on the design)

- **C1. Section ids.** One layer, Layer 1, with sections 1.1–1.4 for the filed §§1–4. Keep the
  clause letters and the sub-items (1)–(6) of §1(b), so that §1(b)(4) is 1.1(b)(4). Conventions
  carries the table from filed §k(x) to 1.k(x). Consumers cite these ids (Consumers).
- **C2. Supplier ids.** The filing's short forms are the families' short references. The designs
  give their heading ids as follows. Recheck each id against the supplier's Conventions table
  when the supplier's design or pull request changes.

  | Filed | Heading id |
  | --- | --- |
  | HLC-I §8, §§9–12 | HyperfiniteLengthCategories §3.8, §§4.9–4.12 |
  | HLC-II §1, §2, §6, §8, §9 | HyperfiniteLengthCategoriesPartII §1.1, §1.2, §2.6, §3.8, §3.9 |
  | HLC-III §4, §9, §§11–13 | HyperfiniteLengthCategoriesPartIII §2.4, §3.9, §§3.11–3.13 |
  | HLC-IV §§1–4, §5, §7, §11, §12, §13 | HyperfiniteLengthCategoriesPartIV §§1.1–1.4, §2.5, §2.7, §3.11, §4.12, §4.13 |
  | HLC-V §11, §12, §14, §§15–17 | HyperfiniteLengthCategoriesPartV §3.11, §3.12, §3.14, §§4.15–4.17 |
  | HLC-VI §1, §2, §5, §6, §7, §9 | HyperfiniteLengthCategoriesPartVI §1.1, §1.2, §2.5, §2.6, §2.7, §3.9 |
  | RSI-I §1, §2 | RestrictionToSynchronizedIntervals §1.1, §1.2 (its triage's C1; the design is not written yet) |
  | Part I §1 | MinimalCostLifts §1 (its id is set by Part I's triage and design; recheck) |

- **C3. Locators.** The formal library (key `OAI26lib`, commit 25d68c0) is cited by file path and
  declaration name. I checked every filed `file:line` against the files: all 37 named
  declarations sit at the filed lines, and none of the six files has `sorry`, `admit` or
  `native_decide`. Line numbers still do not belong in the README. The filing cites no manuscript,
  and the design adds none.
- **C4. No chosen representatives in definitions.** The library takes a representing flag by
  choice in `Pt.leak` (ViewLeak), `Descends.map` (Descend) and the private `shrink` behind `drop`
  (Refine), and the gate refuses `.choose` in a definition. Define each by its property:
  - leak_f(p, q) is the element read in J(V, W) by leak_f(X, Y) for every pair of flags X, Y
    representing p, q;
  - f_*(p) is the point represented by f X for every X representing p;
  - drop(x), for x fitting g, is the point of V that every flag fitting g and representing x in
    refine(V) represents.

  The filed independence clauses of §§1(a), 2(a) and 4(c) are the existence and uniqueness
  statements that make these definitions sound. Keep the filed junk value drop(x) = 0 for x not
  fitting g.
- **C5. Homonyms.** Give each word one meaning, and fix it in Notation:
  - *tracks* (§3(a), a ∈ R_h tracks b ∈ R_g) is not Part I §3's tracks, which are objects
    between arena objects;
  - *descends* (§2(a), for cut maps between views) is not the wire maps that descend of
    HyperfiniteLengthCategoriesPartIII §3.10;
  - *fits*: a point fits g (§3(a), a box with g-moderate value) is not the same notion as a flag
    fitting g (HyperfiniteLengthCategoriesPartIV §4.12(a)), though they agree through projection
    (§4(a));
  - *move*: move(u) on points (§2(c)) is not move_u on flags (HyperfiniteLengthCategoriesPartIV
    §1.4(e)); the first is induced by the second;
  - *leakage*: the leakage D(x, y) of subobjects, leak_f of flags and leak_f(p, q) of points are
    three objects; SwitchActivationAndDetectionPartII's Leakage predicate and the leakage bounds
    of PreparationAtComplexPlaces are unrelated;
  - *refinement*: refine(V) is not the refinement of rewards in HyperfiniteLengthCategoriesPartV
    §2.8;
  - *drop*: a drop (§3(b)) is a class of maps, and drop (§4(c)) is one member of it;
  - *joint*: the joint view J(V, W) is neither a joint law (HyperfiniteLengthCategoriesPartVI
    §1.1) nor the joint frame of two flags (HyperfiniteLengthCategoriesPartIV §3.9);
  - *act*: act(a) on points (§2(d)) is induced by the action on flags of
    HyperfiniteLengthCategoriesPartIV §1.4(e).
- **C6. Locator corrections in the routes.**
  - In §4(b), case h ≤ g: a common box b ≥ 0 of a legal family of points over a *testable* index
    is HyperfiniteLengthCategoriesPartVI §1.2(a). The library uses it there (`Pt.bounded`).
    Cite it in place of RSI-I §1(c), which is the form for every internal index. RSI-I §1 then
    leaves §4's Needs, and RestrictionToSynchronizedIntervals is needed only in §2.
  - The notation paragraph's "a•x = 0 for a ≤ 0" is the truncated action of
    HyperfiniteLengthCategoriesPartVI §0.17(ii), read in an arena through §1.2(b). It is not a
    clause of §2.6(a).
  - Legality over a testable index (§§1(a), 2(a)–(d), 4(b)–(c)) also needs
    HyperfiniteLengthCategories §3.8 (testable types) and §§4.9–4.11 (laws, legality and its
    closure rules). Name them on those Needs lines.
- **C7. Rich/Move.lean is mathematics, not tooling.** Its three statements (`rich_move`,
  `rich_smul`, `rich_sub_smul`) are the steps of the filed rich route of §2(c)–(d): under wealth,
  moves of rich flags along isomorphisms with rich graphs, over petit targets, are rich. The route
  derives them from HyperfiniteLengthCategoriesPartV §§4.15(c) and 4.16(b). Name the three in §2's
  Locators. They get no section of their own.
- **C8. Statuses as filed.** §§1, 3 and 4 are T1. §2 is T1, and its rich clauses of (c) and (d)
  are T1 given HyperfiniteLengthCategoriesPartV §§4.15(c), 4.16(b) and 4.17(a)–(b), which are
  T2 where they stand. Keep §2(b)'s Classification line. Its comparison with StochasticOrders
  §4.1 (on main) is a comparison only, never a need. The section on stop-loss comparison on a
  half-line or a window is HyperfiniteLengthCategoriesPartVI's addition to StochasticOrders, and
  the design names it as that addition.
- **C9. The acceptance test.** `Suggested.lean` states G1, the general form of §3. It needs the
  pair-law cone of HyperfiniteLengthCategoriesPartVI §0.17 and its derived operations (§1.2),
  stated against Mathlib. Restate the minimal structure, or import that roadmap's `Suggested`
  module once it is on main. The view-based sections (§§1, 2 and 4) are not statable at the pins
  (Risks R3). Do not restate arenas, views or length categories in `Suggested.lean`.

## Final targets

Throughout, as filed: g ≤ G are scales, C and D are length categories over G, and V, W, U are
views (objects of the arena of views, HyperfiniteLengthCategoriesPartVI §3.9) of C at g. Readings,
"represents", V-small and V-tiny are those of Part I §1.

1. **Leakage between points of views** (filed §1; library RC/Flags/ViewLeak: `jointUnit`,
   `small_leak`, `Pt.leak`, `Projects.leak`, `Projects.leak_left`, `legal_leak`, `leak_nonneg`,
   `leak_triangle`, `leak_mono`, `leak_id`, `leak_zero`, `leak_neg`, `leak_add`, `leak_comp_le`,
   `leak_sort`, `leak_add_add`, `leak_const`, `leak_shift`, `leak_clip`, `leak_smul`,
   `leak_seg`).
   - For maps f : carrier(V) → carrier(W) of C and flags X, Y fitting g, leak_f(X, Y) is small
     for J(V, W).
   - For p ∈ Pt(V) and q ∈ Pt(W) there is exactly one leak_f(p, q) ∈ R_g read in J(V, W) by
     leak_f(X, Y) for all representing X, Y. When u(V) = u(W) it is also read in V. It is legal in
     (V, W, p, f, q).
   - Rules (1)–(6) of §1(b) hold as filed. These are nonnegativity and the triangle through owe;
     the identity (leak_id = owe(·, ·, 0)); zero, sign and subadditivity in f; composition under
     u(W) ≤ max(u(V), u(U)); sorting and sums; and constants, shift, clip, scaling by max(a, 0)
     and convexity along seg.
2. **Descent, cut isometries and moves** (filed §2; RC/Flags/Descend: `Descends`,
   `Descends.map`, `Projects.map`, `legal_map`, `mono`, `const`, `zero`, `shift`, `scale`,
   `small_sub_leak`, `CutIsometry`, `CutIsometry.over`, `descends`, `owe_zero`, `owe`, `embeds`;
   RC/Flags/ViewMove: `move_isometry`, `rich_desc_move`, `move`, `legal_move`, `Projects.move`,
   `move_refl`, `move_symm`, `move_trans`, `leak_move`, `leak_move_right`, `leak_eq_owe`, `act`,
   `act_one`, `act_mul`, `act_inv`, `Projects.act`, the `MulAction` instance, `legal_smul_act`,
   `rich_smul_act`; RC/Rich/Move per C7).
   - (a) A cut map f from the carrier of a view V of C to that of a view W of D (both at g) that
     descends induces f_* : Pt(V) → Pt(W), well defined, legal in (V, W, f, p), monotone, and
     commuting with c(a), 0, shift and scaling.
   - (b) A cut isometry descends. It satisfies read_W over(f X, f Y) = read_V over(X, Y) and keeps
     owe at every threshold, and f_* is an embedding in the sense of
     RestrictionToSynchronizedIntervals §2(b).
   - (c) For an isomorphism u : carrier(V) ≅ carrier(W) with u(V) = u(W), move(u) = u_* is an
     isomorphism of arena objects (RestrictionToSynchronizedIntervals §2(c)) with inverse
     move(u⁻¹), legal in (V, W, u). It respects identities and composites and satisfies the three
     leakage identities of the filing. It sends rich families to rich families for petit targets
     and petit u.
   - (d) a ↦ act(a) = move(a) is a group homomorphism from Aut(carrier V) to the automorphism
     group of the arena object V. The library proves act(1) = 1, act(ab) = act(a)act(b) and
     act(a⁻¹) = act(a)⁻¹, and gives a Mathlib `MulAction` of Aut(carrier V) on Pt(V). The action
     is legal in (V, a, p), and for a petit family a_i and rich x_i the family act(a_i)x_i is rich.
3. **Drops of precision** (filed §3; RC/Flags/Drop: `Tracks`, `Tracks.eq`, `Tracks.mod`,
   `tracks`, `Pt.Fits`, `Fits.up`, `Fits.bound`, `fits_const`, `fits_clip`, `fits_same`,
   `Fits.both`, `Fits.add`, `Fits.smul`, `Fits.shift`, `Fits.seg`, `Fits.sup`, `Fits.inf`, the
   structure `Drop` with its `Law` and `AllLegal`, `Drop.zero`, `shift`, `clip`, `seg`, `tr`,
   `mass`, `d`, `norm`, `owe`, `tail`, `owe_zero`, `d₁`, `le_iff`, `eq_iff`, `mono`, `box`).
   This holds for an arena A at h, an arena B at g with g ≤ h, and objects V of A and W of B.
   §3(a) gives the closure facts for points fitting g, and §3(b) defines drops. §3(c) says that a
   drop fixes 0 and commutes with shift, clip and seg at tracking parameters. On points fitting
   g, tr, d, norm, owe, tail and d₁ track their images, and m(V) tracks m(W). δx ≤ δy iff
   val owe(x, y, 0) is g-tiny; δx = δy iff val d(x, y) is g-tiny; δ is monotone; and it carries
   boxes to boxes.
4. **G1, the general form of §3 (written here; the library proves the instance).** Let K and L
   be linearly ordered fields with square-root maps, as in HyperfiniteLengthCategoriesPartVI
   §0.17. Let O ⊆ K be a convex subring (y ∈ O and |x| ≤ |y| give x ∈ O), and ρ : O → L a
   monotone ring homomorphism.
   - Say a ∈ K ρ-tracks b ∈ L if a ∈ O and ρ(a) = b. A point x of a pair-law cone P over K fits O
     if it has a box in O.
   - A ρ-drop from P to a pair-law cone Q over L is a map δ : P → Q such that, for x, y fitting O
     and a ρ-tracking b, π(x, y) ρ-tracks π(δx, δy), δ(c(a)) = c(b), δ commutes with +, ⊔ and ⊓,
     and δ(a•x) = b•δx.
   - Then the closure facts of §3(a) hold for O. Every clause of §3(c) holds with "ρ-tracks" for
     "tracks" and with ρ(owe(x, y, 0)) = 0 and ρ(d(x, y)) = 0 for the two tininess conditions.
   - §3 is the case K = R_h, L = R_g, O = {a ∈ R_h : val a g-moderate} and ρ = res_g ∘ val, with
     g ≤ h. There val is an ordered field embedding, res_g is a monotone ring homomorphism on
     g-moderate elements, and its kernel is the g-tiny elements
     (HyperfiniteLengthCategoriesPartII §2.6(a)–(b); §2.6(d) is the same general form for one
     field).
   - The route is the library's. Tracking is kept by sums, differences, products, max, min and
     square roots of nonnegative elements. Square roots need convexity (0 ≤ √a ≤ max(1, a)) and
     monotonicity of ρ (ρ(√a) ≥ 0 and ρ(√a)² = ρ(a)). Q's order and equality are read off owe
     and d (HyperfiniteLengthCategoriesPartVI §0.18).
5. **Refinement and its drop** (filed §4; RC/Flags/Refine: `refine`, `legal_refine`,
   `carrier_refine`, `unit_refine`, `tracks_refine`, `Tiny.of_refine`, `fits_refine`,
   `Pt.fit_clips`, `drop`, `legal_drop`, `drops`, `drop_rep`, `drop_project`, `drop_onto`,
   `drop_leak`, `drop_move`, `drop_act`). Let g ≤ h ≤ G.
   - refine(V), the view at h with V's carrier and unit, is legal in V. Readings in refine(V)
     track readings in V, refine(V)-tiny elements are V-tiny, and fitting passes through
     representation (§4(a)).
   - §4(b): for any arena at h, any scale g, a testable I and legal families of objects and of
     points fitting g, there is a legal family b_i ≥ 0 of g-moderate elements of ℝˢ such that
     clipping at res_h b_i moves each point by a g-tiny d₁.
   - drop is a drop from refine(V) to V (target 3), legal in V. Every flag fitting g that
     represents x in refine(V) represents drop(x) in V, and drop is onto (§4(c)).
   - drop is compatible with leakage (tracking), with move(u) for equal units and with act
     (§4(d)).

All the filed statements stay final targets as filed. G1 stands beside the filed §3.

## Suppliers

All are earlier in the merge order or must be placed there (R1). Ids per C2.

- **MinimalCostLifts (Part I; target #45556).** Only §1: readings (§1(a)), representing flags
  with their rules (§1(b)), and legal lifting of points to flags (§1(c)); library RC/Flags/Reads.
  This part uses no other section of Part I.
- **HyperfiniteLengthCategories.** §3.8 (testable types and probes) and §§4.9–4.11 (laws, legality
  and its closure rules), for the legality clauses (C6).
- **HyperfiniteLengthCategoriesPartII.** §1.1, §1.2(d) (moderate at g is moderate at every
  g′ ≥ g, and G-tiny is g-tiny), §2.6(a)–(c) (R_g, val, res, square roots), §3.8(e)–(f) (legal
  minimisers) and §3.9(e) (the cap mesh), for §§2(b), 3 and 4(b).
- **HyperfiniteLengthCategoriesPartIII.** §2.4, §3.9(c) (0 ≤ D(x, y) ≤ dim x ≤ dim of the
  carrier), §§3.11–3.12 (relations, maps and graphs) and §3.13(c) (isomorphisms keep dim and D).
- **HyperfiniteLengthCategoriesPartIV.**
  - §1.3(a), (d): cut maps and their legal action, which fixes constants;
  - §1.4(d)–(e): shift and scale as rescorings, and moves of flags with identities, composites
    and inverses;
  - §2.5(f): the levelwise comparison of layer integrals;
  - §2.7(c), (e), (f): the rules of leak_f for flags, leakage under moves, and legality;
  - §3.11(d): leak_f(X, Y) = d₁(Y, feed(X, f, Y)), and the rules of feed;
  - §4.12(a)–(d): fitting, common boxes, charts, rel, read, and the smallness of dim(carrier);
  - §4.13: the points of a chart.
- **HyperfiniteLengthCategoriesPartV.** §3.11(a) (petit), §3.12 (rich), §3.14 (wealth),
  §4.15(b)–(c) (rich subobjects and images under maps with rich graphs), §4.16(b) (images of rich
  flags under cut maps) and §4.17(a)–(b) (rich chart points), for the rich clauses of §2(c)–(d).
- **HyperfiniteLengthCategoriesPartVI.**
  - §0.17(ii) (the truncated action) and §0.18 (for G1);
  - §1.1 (arenas, axiom (R));
  - §1.2(a)–(b) (boxes over testable indices; the joint calculus);
  - §2.5(c)–(e) (trace, the order through owe, boxes and clip);
  - §2.7(f) (comparison of tails, which gives d from owe);
  - §3.9(a)–(c) (projection, legal lifting, readings of the operations).
- **RestrictionToSynchronizedIntervals.** §2(b), embeddings of arena objects, and §2(c),
  isomorphisms and the automorphism group (library RC/Flags/Iso: `Embeds`, `Iso`). Its §1 is not
  needed after C6.
- **Mathlib.** `MulAction` (`Mathlib/Algebra/Group/Action/Defs.lean`) for §2(d), and `Monotone`.
  For G1: ordered fields, `Subring` and ring homomorphisms.
- **Additions.** None. The filing asks for none. I searched for every object this part applies,
  and each is stated where the list above cites it (report, "Supplier checks").

## Consumers

Each of the following cites this part by name and filed number. Keep these ids (C1).
- **SimultaneousTranslatedFlagsPartV** (#46648) cites §1(a), §1(b)(3), §1(b)(4) ("the units being
  equal"), §2, §2(c), §2(d), §3, §3(a) and §3(c). It uses act for automorphisms of the views of
  a slot, leak_f of points, the common box of points fitting g, and the tracking of d under a
  drop.
- **SimultaneousTranslatedFlagsPartVI** (#46808, short form "MCL II") cites §2(d), §3(a), §3(c),
  §4, §4(c) and §4(d). It uses the drop δ_g : Pt(V(s)) → Pt(V_g(s)) of a refined view, with
  leakage and act under that drop.
- **SimultaneousVerticalRestrictionPartII** (#46287) cites §3(b), §4 and §4(c). Its §16 (the views
  of the slots) uses the drop from a refinement Z(z) to Z_g(z).

PointInsertionForFlagsPartVI (#46660) cites only Part I (§2). Part I does not consume this part.

## Sources

- **OAI26lib**, the formal library of the openai/math repository at commit 25d68c0, folder
  `lean/OAI/NumberTheory/RankCircuits`. The files are Flags/ViewLeak (§1), Flags/Descend and
  Flags/ViewMove (§2), Flags/Drop (§3), Flags/Refine (§4) and Rich/Move (§2's rich route, C7).
  Flags/Reads is Part I §1, read for the boundary.
  - Licence: Apache-2.0, from the authors' own repository; licence class `author-page`. Recorded
    in `sources.toml` as certified, keyed by Flags/ViewLeak. I read the other files through the
    sources service at the same commit.
  - The library is machine-written and unrefereed. It is consulted as text and never built.
- No book, paper or manuscript is cited, as filed. G1 is written here. Its route is the library's
  for the instance, read for a general monotone ring homomorphism. Nothing goes to
  `needs-references.toml`.

## Risks

- **R1. Every supplier is on the board, and none is on main.**
  - Part I has no triage yet: target #45556 is claimed.
  - RestrictionToSynchronizedIntervals has an open design job (#43245).
  - The HyperfiniteLengthCategories designs are on the board and in the merge order. Neither
    RestrictionToSynchronizedIntervals nor MinimalCostLifts is in the merge order yet.
  - Until all of these are roadmap pull requests, the section check reports their citations as
    UNRESOLVED. That is sequencing, not a defect. Ids can still change, so recheck them (C2).
  - Merge order: after the HyperfiniteLengthCategories family, RestrictionToSynchronizedIntervals
    and MinimalCostLifts, and before SimultaneousTranslatedFlagsPartV and PartVI and
    SimultaneousVerticalRestrictionPartII.
- **R2. Part I §1 may be redistributed.** Part I §1(b)–(c) restate, in the language of
  representing flags, much of HyperfiniteLengthCategoriesPartVI §3.9(a)–(c) and
  HyperfiniteLengthCategoriesPartIV §§4.12–4.13. If Part I's triage or design cites those in its
  place, this part cites the same sections. The edit is small, and the order is unchanged.
- **R3. Statability.** Views, arenas, length categories, residue fields of scales, legality and
  rich families are defined by roadmaps not yet built, and none is in the pinned libraries. Only
  G1 is statable at the pins (C9). It needs the pair-law cone of HyperfiniteLengthCategoriesPartVI
  §0.17, which must be restated minimally or imported once that roadmap is on main.
- **R4. Definitions by choice** (C4). If the design copies the library's definitions, the gate
  refuses them. The characterising-property definitions cost nothing.
- **R5. Source.** The only source is an unrefereed machine-written library. All six files read
  have no `sorry`, `admit` or `native_decide`, and the filed statuses are kept (C8). The routes are
  complete from the cited sections, with every inequality written out in the filing.
- **R6. Size.** The part has four sections. Reviewers may propose folding it into Part I. Do not:
  the filing chose two parts, three consumers cite "Part II" by name, and the two plans are
  disjoint.
