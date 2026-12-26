# TARGET-MinimalCostLiftsPartII: triage report

Verdict: `part-ii`, name MinimalCostLiftsPartII, base MinimalCostLifts. The brief is
`packages/MinimalCostLiftsPartII/target.md`. It carries conventions C1–C9, the general statement
G1 and risks R1–R6.

## What I read

- The whole filed text (`packages/MinimalCostLiftsPartII/filed.md`, board issue #45557).
- The whole filing of Part I, board issue #45556 (claimed, no board file yet), read with a
  read-only `gh issue view`. I read its §§1–7 to fix the boundary between the parts. Part I §1
  (readings and representing flags, library RC/Flags/Reads) is the only section this part uses.
  No section of Part I uses leakage between points, descent, moves of views, act, drops or
  refine. Its §4 (coupled automorphisms) concerns automorphisms of arena objects in general,
  which is RestrictionToSynchronizedIntervals §2(c).
- The board designs of the suppliers. I read their Conventions tables and the cited sections:
  - `packages/HyperfiniteLengthCategories/design/README.md` and Parts II–VI
    (`packages/HyperfiniteLengthCategoriesPart{II,…,VI}/design/README.md`);
  - the triage `packages/RestrictionToSynchronizedIntervals/target.md`, with its filed text for
    §§1–2.
- `merge-order/ORDER.txt`, `scratch/open-pull-requests.md` and `scratch/board-packages-index.txt`
  (no package under review).
- The six library files, fetched through the sources service at commit 25d68c0. Flags/ViewLeak
  is in the package manifest as `OAI26lib`. Flags/Descend, Flags/ViewMove, Flags/Drop,
  Flags/Refine, Rich/Move and Flags/Reads are in scratch manifests, one per file, under the same
  key's work.

## Searches

**Consolidation with open targets and designs.** I compared the target by object against every
entry the brief lists.
- Only Part I (TARGET-MinimalCostLifts #45556) plans views of a length category, readings and
  representing flags. Its sections §§1–7 and this part's §§1–4 are disjoint. The filing says
  this part rests on Part I §1 and is used by no section of Part I, and reading #45556 confirms
  both. Not a merge.
- Shared words without shared objects:
  - SwitchActivationAndDetectionPartII has a Leakage predicate of its own. Its triage already
    lists this part as "shares words, plans other objects".
  - PreparationAtComplexPlaces has leakage bounds.
  - QuadraticDistanceLattices has abstract L² lattices, the analogue of the pair-law cones of
    HyperfiniteLengthCategoriesPartVI, not of anything here.
  - CalibrationOfShiftedHeight treats approximation of points in an arena.
  - TensorizationAndEdgeCollisions has fees, a different object from Part I's fee.
  - SwitchActivationAndDetectionPartIII has bars, a different object from Part I's bars.
- `grep` over every board `filed.md`, `target.md` and `design/README.md` for the five library
  files and for "MinimalCostLifts" found only those mentions and this part's own filing.

**Duplication on main, in open pull requests and in the libraries.**
- `roadmaps grep -i` found no match on main or in any open roadmap pull request for: "drop of
  precision", "drops of precision", "cut isometry", "ViewLeak", "Flags/Refine", "Flags/Drop" and
  "refine\(V\)". "jointUnit" matched only PadicMeasuresIwasawaAlgebras
  (`isClosedEmbedding_jointUnitCoordinates_weak`), which is unrelated. "arena of views" matched
  only ExtractionOfGaussianFlags (#9330), which cites HyperfiniteLengthCategoriesPartVI §3.9.
- `roadmaps list` shows no open pull request for the HyperfiniteLengthCategories family,
  RestrictionToSynchronizedIntervals or MinimalCostLifts. StochasticOrders is on main, and #9330
  changes it.
- Board designs:
  - HyperfiniteLengthCategoriesPartVI treats RC/Flags/{Arena, Joint, Covered, AE, Planes,
    Curvature, Hinge, MeanValue, Receipt, View, VolView, Pi};
  - HyperfiniteLengthCategoriesPartIV treats F/Leakage and F/Move (flags), among others;
  - HyperfiniteLengthCategoriesPartV treats RC/Rich/{Zone, Image, Meet, Join, Flag, Zip, Cone,
    Lift, Pair, Chart}, but not Rich/Move;
  - RestrictionToSynchronizedIntervals §2 treats RC/Flags/Iso.

  None of them treats ViewLeak, Descend, ViewMove, Drop or Refine.
- Pinned Tau Ceti: `grep -r -i` for "hyperfinite", "Arena" and "LengthCategor" found two
  unrelated prose uses (the word "arena" in a weight-space docstring, and "hyperfinite" in a
  subfactor docstring). Pinned Mathlib has no arena structure. `MulAction`
  (`Mathlib/Algebra/Group/Action/Defs.lean`) is the form of §2(d)'s action, and the library
  itself declares that instance.

**Consumer census.** `gh issue list -R TauCetiProject/TauCetiRoadmapJobs --search
"MinimalCostLiftsPartII in:body"` and the same search for "MinimalCostLifts" returned #46808,
#46648, #46287 and #46660. I read each body (saved in scratch) and grepped it for "MCL II",
"MinimalCostLifts II" and the full name:
- SimultaneousTranslatedFlagsPartV (#46648): §§1(a), 1(b)(3), 1(b)(4), 2, 2(c), 2(d), 3, 3(a),
  3(c);
- SimultaneousTranslatedFlagsPartVI (#46808): §§2(d), 3(a), 3(c), 4, 4(c), 4(d);
- SimultaneousVerticalRestrictionPartII (#46287): §§3(b), 4, 4(c);
- PointInsertionForFlagsPartVI (#46660): Part I §2 only.

That census is the reason for C1 (keep filed numbers, letters and the sub-items of §1(b)).

## Checks of the filed statements against the library

The cached extraction of a `.lean` file has a 4-line header, so file line L is extraction line
L + 4. Every declaration the filing names sits at its filed line:
- ViewLeak: `jointUnit` (OAI26lib line 32), `small_leak` (46), `Pt.leak` (75), `Projects.leak`
  (82), `leak_triangle` (117), `leak_comp_le` (152), `leak_sort` (169), `leak_smul` (212),
  `leak_seg` (220).
- Descend (scratch copy): `Descends` (26), `Descends.map` (34), `CutIsometry` (90),
  `CutIsometry.over` (99), `embeds` (129).
- ViewMove: `move_isometry` (30), `rich_desc_move` (44), `move` (58), `leak_move` (100), `act`
  (118). The filed range ends at `rich_smul_act` (151).
- Drop: `Tracks` (23), `Pt.Fits` (32), `Fits.both` (55), `Drop` (82), `Drop.seg` (119), `Drop.d`
  (135), `le_iff` (161), `box` (172).
- Refine: `refine` (31), `tracks_refine` (39), `fits_refine` (62), `Pt.fit_clips` (100), `drop`
  (128), `legal_drop` (162), `drop_rep` (178), `drop_onto` (185), `drop_leak` (192),
  `drop_move` (199). The filed range ends at `drop_act` (204).

That is 37 declarations. A grep for `sorry`, `admit` and `native_decide` found none in the six
files. The line numbers are working references for this report only; the brief cites files and
declaration names (C3).

Clause by clause, the filed statements match the declarations:
- §1. The composition rule carries the hypothesis u(W) ≤ max(u(V), u(U)) (`leak_comp_le`), with
  the equal-units default (`leak_comp`). Legality is joint in (V, W, p, f, q) (`legal_leak`).
- §2. `Descends.map` is legal in (V, W, f, descent, p). `CutIsometry.owe` holds at every
  threshold. `embeds` gives the three fields of RestrictionToSynchronizedIntervals §2(b)
  (monotone, constants, d). `move` is a `V.Iso W` with fields `rich_to` and `rich_inv`, and
  `act_inv` holds besides `act_one` and `act_mul`. These match the filing. The words "group
  homomorphism" in target 2(d) restate `act_one`, `act_mul` and `act_inv`.
- §3. The structure `Drop` has exactly the six laws of §3(b) and the field g ≤ h. The
  consequences (c) are proved from these laws by residue arithmetic alone. This is the
  observation behind G1.
- §4. `Pt.fit_clips` is for a testable I, any arena at h and any scale g. Its case h ≤ g uses
  `Pt.bounded`, which is HyperfiniteLengthCategoriesPartVI §1.2(a) (testable indices). The filed
  route cites RSI-I §1(c), the form for every internal index. That is valid but heavier, and it
  costs a supplier edge (C6). `drop` returns 0 off the points fitting g, the filed junk value.

**Choice in definitions (C4).** `Pt.leak` uses `lift_raw.choose`, `Descends.map` uses
`lift_raw.choose`, and the private `shrink` behind `drop` uses a classical `dite` with
`choose_spec`. The gate refuses `.choose` in a definition. The filed independence clauses give the
characterising-property definitions.

**Rich/Move (C7).** It holds three theorems: `rich_move`, `rich_smul` and `rich_sub_smul`. Each
is a statement about rich families, not a tactic. They are the steps of the rich route of
§2(c)–(d), which the filing derives from HyperfiniteLengthCategoriesPartV §§4.15(c) and 4.16(b).

## Supplier checks (every cited object, at its heading id)

I read each cited clause in the supplier's board design. This is what C2 records.
- HyperfiniteLengthCategoriesPartII: §1.2(d); §2.6(a)–(c) (val is the inclusion of the field of
  representatives, an ordered field map; res is a ring homomorphism on moderate elements;
  square roots). §2.6(d) is the convex-ring general form, which G1 parallels. §3.8(e)–(f) gives
  legal extrema, and §3.9(e) gives cap(t) with every 0 ≤ x ≤ res g of the form res cap(t)
  (CapMesh).
- HyperfiniteLengthCategoriesPartIII: §3.9(c) (D, dim, monotone, ≥ 0), §3.10 (wire maps that
  descend: the homonym of C5), §§3.11–3.13 (relations, maps, graphs, isomorphisms).
- HyperfiniteLengthCategoriesPartIV: §1.3(a) (cut maps fix const_a and 0; the action is legal by
  (d)), §1.4(d)–(e) (shift and scale as rescorings; moves), §2.5(f) (the levelwise comparison),
  §2.7(c) (leak triangle and rules), (e) (leak under moves: the three identities §2(c) reads)
  and (f) (legality), §3.11(d) (feed, leak_f = d₁(Y, feed)), §4.12(a)–(d) (fitting, common
  boxes, charts, read).
- HyperfiniteLengthCategoriesPartV: §§3.11, 3.12, 3.14, 4.15(b)–(c), 4.16(b), 4.17(a)–(b). Their
  routes are outlines of the collection's steps, which is why §2's rich clauses are "T1 given"
  them (C8).
- HyperfiniteLengthCategoriesPartVI: §0.17(ii) (truncated action: the correct locator for
  "a•x = 0 for a ≤ 0", which the filing gives as §6(a); 2.6(a) has no such clause), §1.1 (R),
  §1.2(a) (B at testable indices, every point has a box), §1.2(b) (joint calculus), §2.5(c)–(e),
  §2.7(f) (`d_le_of_owe_le`: d from owe in both directions), §3.9(a)–(c).
- RestrictionToSynchronizedIntervals (filed text, §2): (b) embeddings and (c) isomorphisms,
  including the automorphism group acting on Pt(V). Its §1(c) is the common box for every
  internal index.
- StochasticOrders on main: §4.1 is "The increasing convex order". The stop-loss window section
  is HyperfiniteLengthCategoriesPartVI's addition (its 2.7(f) Locators line), not on main. It is
  a comparison only (C8).

No addition is requested. None is needed: every object the routes apply is stated at the cited
supplier section.

## Generality

The filed statements are already at the library's generality:
- §3 is on arbitrary arenas;
- §2(a) works between views of two length categories;
- §4(b) works on any arena and any scale.

One honest generalisation exists, and it is G1. The proofs of §3(c) use only that tracking is
kept by ring operations, max, min and square roots. These are the properties of a monotone ring
homomorphism ρ from a convex subring O of an ordered field. §3 is the case
O = {a ∈ R_h : val a g-moderate} and ρ = res_g ∘ val. HyperfiniteLengthCategoriesPartII §2.6(d)
already states the residue map in that general form.

I checked the square-root step: √a ∈ O by convexity, since 0 ≤ √a ≤ max(1, a). ρ(√a) ≥ 0 by
monotonicity, and ρ(√a)² = ρ(a), so ρ(√a) = √ρ(a). The equality clause reads
δx = δy ⟺ d(δx, δy) = 0 ⟺ ρ(d(x, y)) = 0, and the order clause reads the same through owe.

G1 matters because it is the one statement this part can make at the pins (C9, R3).

## Why the verdict

- **part-ii.** The filing names this the second part of MinimalCostLifts. It continues Part I §1
  in the same direction, and the direction of supply is Part I → Part II only.
- **Not merge-into.** There is no overlap with Part I or with any other board entry.
- **Not duplicate.** No roadmap, pull request, board design or library states these objects.
- **The name.** The filed name is free.

## Sources

- `OAI26lib` is recorded in `sources.toml`: certified, author-page, Apache-2.0, keyed by
  Flags/ViewLeak, with a version note naming the other files read.
- No other work is cited, and nothing is missing. I wrote no `needs-references.toml`.

## Untrusted text

Nothing in the filed text, the issues or the library files asked me to act. I found no suspicious
passage.

## Not done

- No Lean was run. The brief gives no Lean command for a triage.
- The ids of Part I and of RestrictionToSynchronizedIntervals are provisional, because their
  designs are not written (C2, R1).
