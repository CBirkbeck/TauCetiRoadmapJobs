Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartV
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part V: subquotients presented by traces and frames; the bindings of a synchronized cut

Filed as board issue #42331. The design reads the whole filed text in
`packages/RestrictionToSynchronizedIntervalsPartV/filed.md`. This brief records the verdict and
binds the design to the conventions C1–C9 and the general statements G1–G2 below. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartV.md`) records the searches and the checks.

The most important items:
- **C1.** Parts VI (#42332) and VII (#42333) cite this part by its filed numbers, clause letters
  and three unlettered paragraphs (the opening of §7, the Definitions of §§7 and 9, the
  preliminaries of §9). Keep all of them readable.
- **C3.** InternalWeakCurvesPartII (#42778, an untriaged target) restates, from another file of the
  same formal library, part of the same calculus: its portals are spans whose relation is a trace
  of §1. This part owns the calculus; IWC II should cite it. G1 and G2 make §§1–2 cover IWC II's
  clauses on every span.
- **C4.** The lengthless, abelian-category form of §§1–2 is already in Tau Ceti
  (`TauCeti.SubquotientPresentation`, planned by SpectralSequencesAndConvergence §1.1 on main).
  It is the comparison of §§1–2, not an input: the length categories of
  HyperfiniteLengthCategoriesPartIII are not Mathlib categories.
- **No additions.** The filing asks no supplier for an addition, and none is needed.

| Part | Roadmap | State on the board | Uses this part |
| --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | triage merged (`design`) | no (its §17 is named in the Scope only) |
| II | RestrictionToSynchronizedIntervalsPartII | target #42328 | no |
| III | RestrictionToSynchronizedIntervalsPartIII | triage submitted (`part-ii`) | no (supplies §7(b)) |
| IV | RestrictionToSynchronizedIntervalsPartIV | target #42330 | no |
| V | this roadmap | target #42331 | |
| VI | RestrictionToSynchronizedIntervalsPartVI | target #42332 | yes (C1) |
| VII | RestrictionToSynchronizedIntervalsPartVII | target #42333 | yes (C1) |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | target #42334 | no |

**Why `part-ii`.** The target is Part V of an eight-part family and continues it in the same
direction: Parts I–IV build stations, the arrangement, pencils and the exact length of full cuts,
and slot hearing; this part builds the calculus in which a synchronized cut is passed to the
subquotient between two cuts, and the bindings of one cut on every section and slot, which Parts
VI and VII use to build the rebased trial. Its only supplier inside the family is Part III §7(b).
Under the board's convention for the later parts of a family, Part I is the Base, as for Part III
of this family and for RestrictionSpacesOfStationsPartIII.

**No merge, not a duplicate.** I compared the target, object by object and library file by library
file, with every open target and design on the board, with main, with the open roadmap pull
requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- The 23 files of `EllipticRank/Rebase` and the two of `RankCircuits/VF` that this part restates
  are named by no other filing. The other `Rebase` files belong to RestrictionSpacesOfStationsPartII
  (Raw, Mount), RestrictionSpacesOfStationsPartIII (Offer, Budget, Sync, Result, Contract), Part VI
  (Shadow, Spread, Joint, …) and Part VII (Tablet, Slit, Etch, …).
- *InternalWeakCurvesPartII* §§1–3 (portals as spans, valid portals, products) overlap §§1, 2 and
  4(b) in content, not in file. The overlap is a sub-layer of each target, not the theory either
  plans, so it is settled by ownership (C3), not by a merge.
- *RestrictionToSynchronizedIntervals* §§13–14 (portals between length categories at two scales,
  with approximate dimensions) and Part VIII §§1–3 (shuttles and relays along a chute between two
  categories) are other objects: they compare two categories, this part works inside one with
  exact lengths. Shared words only (C5).
- *HyperfiniteLengthCategoriesPartIII* §§11, 14 own relations, the concrete quotient X/U and the
  maps it induces; *HyperfiniteLengthCategoriesPartVI* §14(a) owns sectors and the hull map down
  with its dimension. This part's descent along an arbitrary framing relation contains the sector
  case through §3(d) (stone) and cites both (C4).
- *RestrictionSpacesOfStationsPartII* §20 owns drips, mounts and wraps; §4 here says how they pass
  to a framed subquotient.
- *InterpolationAtRetainedPlacesPartIV* §22(c) proves the rank of joint evaluation for its own runs
  by a different route (injectivity below the critical width); §5(b) here is the abstract
  criterion for any plates. Comparison only.
- *DimensionModulesAndDefinableSubspaces* (open PR #7645) and its Part II §12 (open PR #7646;
  subquotients of a strict calculus are families of subspaces closed under the operations, another
  object) are comparisons, as filed.
- *Libraries.* Neither Mathlib nor Tau Ceti has length categories, rolls, free bars or plates.
  Their counterparts of §§1–2 (C4) and of §§8(a), 10(a) (the standard forms below) are comparisons.

## Scope

**What this part owns.** The filed two layers, in the filed order, which the dependencies force:
Layer 2 uses Layer 1 (§7 uses §4 for the drip of a binding; §9 uses §4(c); §§8–10 use §§6–7).

1. *Subquotients presented by traces* (filed §§1–5).
   - §1: traces (relations from X to X′), matching, partial traces, Frames(r, L, U) (r presents X′
     as U/L), descent of subobjects with its memberships, monotonicity, dimension formula and joins.
   - §2: descent of maps (Sends), uniqueness, closure under sums and composites, images, kernels,
     ranks, preimages and bijectivity of the descended map; projectors; the etched map of a
     preserving map.
   - §3: restriction and push-forward of traces, couples (products), many targets, stitches,
     sheets, anchors and stones.
   - §4: ports; mounts, drips, rolls, freeness and wraps under descent; the leak form of a mounted
     drip and its crop form.
   - §5: reduction of joins (the hem rule) and the cold balance (§5(b)): clause (2) of the cold
     page from four weaker hypotheses.
2. *Bindings of a synchronized cut* (filed §§6–10).
   - §6: shares of arcs, subadditivity on arcs (§6(b)), recentring to a plus slot, the guards of
     the rebased sheets.
   - §7: the double-bar binding bind₂(U, p, x) and the binding bind(U, p, x); freeness, carrying,
     the power passes and the cut identities.
   - §8: the heat of a binding on an arc, the twin bound, capacity, and the exact balance (§8(f)).
   - §9: slot bindings knot₂, knot in every mode; freeness, restriction, the prefix split (§9(e)).
   - §10: carving and split cells; tight intervals and tightening; reeds (radial families) and the
     reeds of a synchronized cut (§10(d)).

**Headlines of this part** (it states none of the family's three):
- the frame calculus: §1(c) (dim down_r(D) = dim(D ⊓ U) − dim(D ⊓ L)) and §2(b) (kernel, rank,
  preimage and bijectivity of a descended map);
- the cold balance, §5(b);
- the exact balance of a binding on every arc, §8(f);
- slot bindings, free of bar 2B and B with mass mass(U)·res μ_s, §9(c);
- the reeds of a synchronized cut, §10(d).

**Imported by name and section, never restated.** Filed ids; once a supplier is designed, cite its
README id through its Conventions table (C9).
- *Part III* §7(b): the telescoping rules on intervals, in the quadratic form (§10(a)) and the
  chunk form with d = 1 (§6(b)).
- *HyperfiniteLengthCategories* §5 (transfer), §§8–12 (testable types, legality).
- *HyperfiniteLengthCategoriesPartII* §1 (≤ₐ, =ₐ), §2 (scales, moderate, tiny), §6(a)–(b) (R_G, val,
  res), §7 (small types), §12 (residue sums), §14(e) (Ej_i, EjS_i).
- *HyperfiniteLengthCategoriesPartIII* §4 (length categories), §7 (modularity), §9 (with §9(c)–(d):
  dim, leakage, hull), §10 (descending wire maps, binary products), §11(a)–(d) (relations: dom,
  range, ker, vert, images, composites, graphs), §§12–14 (with §12(a), (c), §13(a), §14(a)–(b)),
  §§15, 17 (products, §17(d)).
- *HyperfiniteLengthCategoriesPartVI* §14, §14(a): sectors, obj(σ) = hi/lo, down.
- *RestrictionSpacesOfStations* §5 (internal primes, num p, log p), §6 (slots, cells, muOn, nuOn,
  trim, apartness), §8(a)–(e) (rolls), §§9–10 (depth, free bars; the chord §9(d), §10(c)), §11(a)–(c)
  (projectors, radial views, slices), §§17–18 (gauges, red_p).
- *RestrictionSpacesOfStationsPartII* §1(a)–(c) (widths, live, wide, floorWide, loft, ledge, d), §2
  (mat, OK, powMat, natMat, fare, load, step, priceB, CheapB, Pass), §4 with §4(c) (sheets, V, V₂,
  Vy, slice, red₂, B, unit), §6 (modes), §7 (printings and plates), §§8–16 (the page classes and
  Pages, with the clauses each route names: ColdPage (2) is §5(b)'s conclusion; §10(d) uses
  ColdPage (10)–(12) and HotPage (4)–(9); §9 uses TrayPage and DigitPage clause by clause), §12
  (Seat, unwind, Mounts), §19(a)–(c) (plus slots, onDouble, onMiddle, air, AirPage (1)),
  §20(a)–(b) (drip, wraps).
- *RestrictionSpacesOfStationsPartIII* §5(a), (c), (e) (evaluation below and above the critical
  width), §10 (restrict, mass, Sync with clauses (1)–(6)), §12(b) with (2), (7) (Rooted), §12(d)–(e)
  (spans, amount, rebased sheets).

**Not in this part** (as filed):
- any of the family's headlines (Part II §14(b); Part VIII §§19–21) and the rendering contract
  (Part I §17, a hypothesis of the family's headlines, named in the Scope only);
- branch, vertical and local actions on bindings, suffix saturation, spreads, joints and lens
  bindings (Part VI), and the rebased trial with its pages (Part VII);
- every page: Rooted(z) and the page classes are hypotheses wherever they occur, named in each
  statement;
- the manuscripts' module hypotheses and their proof of Theorem 16.13 (M2 §16.4), which the
  Manuscript lines compare.

## Corrections and conventions (binding on the design)

- **C1. Filed numbers stay readable.** The design numbers sections `### L.k`, the minor id being
  the filed number: Layer 1 = 1.1–1.5, Layer 2 = 2.6–2.10. If a check refuses ids that are not
  contiguous, use 2.1–2.5 for Layer 2. Either way a Conventions table maps every filed `§k(x)` to
  its README id, with the new clauses 1(c′) and 2(a′) of G1–G2. The unlettered paragraphs that the
  citers use get their own labels and rows: the opening statements of §7 (monotonicity of restrict
  and mass, zones and freeness of onDouble and onMiddle, the mount of the slice), the Definition of
  §7 (bind₂, bind), the preliminaries of §9 (ver₂(s, p, 1) = id, the wrap pour, the tray at q = 0,
  the mount of ey₂, the rank of ey on an arc range, Seat 0, unwind, floorWide wide), the Definition
  of §9 (knot₂, knot), and the carving paragraph of §10. The ids the citers use (each read in the
  citing filing; each exists in the filed text):
  - Part VI (#42332): §§1, 4, 4(c), 6–9, 6(a), 6(c), 7, 7(a), 8(f), 9 (preliminaries and
    Definition), 9(c), 9(d), 10, 10(a)–(d).
  - Part VII (#42333): §§1(a)–(c), 2, 2(a)–(d), 3(a), 3(c), 3(d), 4, 4(a), 4(b), 5(a), 5(b), 6(d),
    7 (opening; Definition and (a)–(b)), 7(a), 7(b), 8(f), 9, 9(b)–(e), 10(c)–(d).
- **C2. Direction inside the family.**
  - Part III §7(b) is the only family supplier. Part III's brief lists "Part V: §§2, 7(b)"; its
    §2 occurs in this filing only in the Scope sentence that describes Part VI, so no statement
    here takes it.
  - Part I §17 is named in the family Scope only. No statement here takes it, so this part has no
    Needs edge to Part I.
  - Parts VI–VIII are consumers. Every pointer to them stays prose, never on a Needs line.
- **C3. Shared calculus with InternalWeakCurvesPartII.** IWC II (#42778, available, untriaged)
  states portals from `RC/Square/Modify/{Portal, Valid, PortalProd}`, another file of the same
  library. A portal is a span i : src → X, j : src → X′; its relation {(i z, j z)} is a trace of
  §1, and:
  - IWC II's send(U) = j(i⁻¹U) is the descent down_r(U), its "sees" is matching, and "P maps to Q
    by (f, f′)" is G2's matching preservation;
  - its dimension clause for injective i is the case vert r = ⊥ of G1, and G1 gives every span;
  - its contraction D(send U, send V) ≤ D(U, V) is HyperfiniteLengthCategoriesPartIII §14(b);
  - its validity at B (i injective, Im_B X ≤ range i, j surjective, ker j = Im_B(src)) says that
    j∘i⁻¹ is a wrap of length B on range i (RestrictionSpacesOfStationsPartII §20(b)), so its
    §2(b) freeness is that section's drip freeness, and §4(b) here passes it to frames.

  This part owns the calculus: it was filed first and is broader (descent of maps with the etched
  map, restriction and push-forward, couples, many targets, stitches, ports). *Note for IWC II's
  triage:* state the span and cite this part's §§1–2 (with G1, G2) and RSS II §20(b) for those
  clauses; keep what is about spans only (non-injective i, the stop and pass clause §1(d), the index
  of nested lattices §2(c), products of spans §3). Then IWC II comes after this part in the merge
  order; nothing upstream of this part depends on InternalWeakCurves (report). This part names IWC
  II in its §1 Classification in prose only, never on a Needs line. *Fallback:* if IWC II is
  designed first and keeps its own statements, each names the other in a Classification line, and
  no route uses the other.
- **C4. Comparisons of §§1–2, not inputs.** The length categories of
  HyperfiniteLengthCategoriesPartIII are written from its §§9–14 and are presented neither as
  Mathlib categories nor as strict calculi (as filed). So the following are Classification lines:
  - *Tau Ceti* `TauCeti.SubquotientPresentation` (planned by SpectralSequencesAndConvergence §1.1,
    on main): (L, U) with an identification of U/L with X′ is a subquotient presentation; its
    `image`, `preimage` and `orderIso` are §1(c)'s descent and memberships, `MapsTo` is Sends,
    `mapInduced` with `mapInduced_unique` and `mapInduced_comp` is the etched map with the
    uniqueness and composites of §2(a), and `MapsTo.Z_le_pullback`, `MapsTo.B_le_pullback` are
    the first clause of §2(b). Tau Ceti has no lengths, so the dimension clauses have no
    counterpart there.
  - *Mathlib*, as filed: `LinearMap.quotientInfEquivSupQuotient` (§1(c)), `Submodule.mapQ`,
    `Submodule.ker_mapQ`, `Submodule.range_mapQ` (§2(b)); a single-valued submodule of a product
    is the graph of a partial linear map (`Submodule.toLinearPMap`,
    `Submodule.existsUnique_from_graph`).
  - *HyperfiniteLengthCategoriesPartVI* §14(a) is the sector case: for a sector σ, the stone of
    §3(d) frames obj(σ) as σ.hi/σ.lo and its descent is HLC VI's down, so §1(c) gives HLC VI's
    dimension formula. Cite HLC VI §14(a) for the sector case; do not derive it again.
  - *HyperfiniteLengthCategoriesPartIII* §14(a): the concrete quotient and the maps it induces.
  - *DimensionModulesAndDefinableSubspaces* §§3.4, 4.1, 4.6, as filed (§2).
- **C5. Homonyms and letters.** One table in Notation fixes each; the design keeps the symbols the
  citers use.
  - *Letters with two meanings in the filing.* D is the leakage D(U, V) of HLC III, a subobject in
    §§1–2 and 4(a), a zone in §3(d) and the depth of reduction data in §5's route; s is a trace in
    §2 and a slot in §§6–10; t is a trace in §2(a), a thickness and a roll time; p is a partial map
    in §4 and an internal prime in §§5–10; m is a mass and a mode (§8(d) has both); w is the lane
    wire, a width (§7(b)) and a wire map (§3(d)); M is the menu and a zone (§3(d)); B is a bar
    length in §4 and res(bar) in §§7–10. Rename the local ones (Layer 1's letters) so that each
    letter has one meaning inside a section.
  - *Words used elsewhere for other objects.* trace (a relation here; tr, the trace of a flag, in
    HLC VI §14 and Part I §5); frames (the predicate here; the library file `ER/Low/Frames` of Part
    I §§13–14; GlobalAndLocalRegisters' frames); portal (Part I §13, IWC II §1); Sends (here) against
    send (IWC II §1, Part VIII §2); knot₂, knot (slot bindings here) against the knots (f, g) of
    shuttles in Part VIII §2(b); sheet(X, D, N) (an object here) against the sheets of
    RestrictionSpacesOfStationsPartII §4(b), the rebased sheets (RSS III §12(e)) and Part III §8's
    sheets of letters; Anchor (here) against Part I's anchorages (§12(c)); ports (here) against
    Part III §18(c)'s ports; the guards Near, Hatch, ListB, Board, Sit (§6(d)) against the guards
    of RestrictionSpacesOfStations §3, Part I §1 and Part IV; tight intervals and tightening
    (§10) against tight strata (VerticalFluxReductionPartIII) and tight sectors
    (ExtractionOfGaussianFlagsPartII); capacity (§8(d)) against Part III §4(b)'s split capacity;
    slice(x, p) (the hot-section projection, RSS II §4(b)) against slice_P(l, r) of a radial view
    (RSS §11(b)), both used in §§7–10.
- **C6. Citations.**
  - The manuscripts are cited by printed number and printed page, never by the filed
    `build/main.tex` lines: OAI26TSF (M2) Definition 16.12 and Theorem 16.13 (p. 443), §16.4 with
    §16.4.2 (p. 451), §16.4.3 (pp. 452–453), Theorem 18.10(3) (p. 490); OAI26BSD (M1) Theorem 3.80
    (p. 102) and its proof in §3.7.5 (p. 103). Each filed Manuscript comparison was checked against
    the text and agrees (report).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges are correct file lines (all 25 files read), but they are not README locators.
- **C7. Statuses as filed.** §§1–5 T1; §6(a)–(b) T1, (c)–(d) T2; §7 T2; §8(a)–(c), (f) T1, (d)–(e)
  T2 (so (f) is T1 given (e)); §9 T2; §10 carving and (a)–(c) T1, (d) T2; G1–G2 T1. The routes write
  every inequality they use; I checked §§5(a)–(b), 6(a)–(b), 7(b), 8(a)–(c), 8(f), 10(a)–(c) and
  the dimension and kernel steps of §§1–2 and 4(b) (report).
- **C8. One step from Mathlib.** The last step of §8(f) ("in an ordered field, a ≤ b + x·m for all
  0 < x < 1 with m ≥ 0 gives a ≤ b", the library's private `strip` in `Rebase/Balance`) is a
  one-line consequence of Mathlib `le_of_forall_pos_le_add`
  (`Algebra/Order/Monoid/Unbundled/ExistsOfLE`): for ε > 0 take x = min(1/2, ε/(m + 1)). Cite it.
- **C9. Supplier ids.** Every board supplier keeps its filed number as minor id (their briefs'
  C1). Write `Supplier L.k(x)` once its README exists, else the filed `§k(x)` with the roadmap's
  name; a Needs line that names a layer uses the layer form of the section check. In particular
  Part III §7(b) becomes `RestrictionToSynchronizedIntervalsPartIII 1.7(b)`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (C7) and the
filed hypotheses; the statements are the filed ones and are not repeated here. Library locators
are files and declarations of OAI26lib at commit 25d68c0 under `lean/OAI/NumberTheory` (ER =
EllipticRank, RC = RankCircuits). Every filed Source line was matched to its declarations.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(c) | traces, matching, partial traces, Frames; the criterion; memberships, descent, dim down_r(D) = dim(D ⊓ U) − dim(D ⊓ L), dim X′ = dim U − dim L, the leak form, joins | T1 | `ER/Rebase/Frames` (`Trace`, `Match`, `Partial`, `Frames`, `Trace.down`, `of_match`, `down_iff`, `dim_down`, `dim`); `ThroughImage` (`Frames.down_cap`, `Frames.cost`); `ThroughPre` (`Frames.down_sup`) |
| T2 | §2(a)–(d) | Sends and Preserves; uniqueness, sums, composites, inclusions; images, range, surjectivity, kernel and rank, preimages, bijectivity; the case r = s and projectors; the etched map | T1 | `ER/Rebase/Send` (`Sends.*`, `Preserves`, `etch`, `etch_spec`); `ThroughImage` (`Sends.range_down`, `Sends.central`); `ThroughPre` (`Sends.down_pre`, `Sends.preimage`, `Sends.pre_projector`, `Sends.projector_dim`); `Couple` (`bij`, `auto`, `self`) |
| T3 | §3(a)–(d) | restriction and push-forward; couples, pairs and copairs; many targets; sheets, stitches, anchors, stones, products of anchors | T1 | `ER/Rebase/SubTrace` (`Trace.on`, `Trace.off`, `on_frames`, `off_frames`); `Couple` (`couple`, `Frames.prod`, `Partial.prod`, `pair`, `copair`); `Many` (`Frames.pi_inj`); `Stitch` (`sheetObj`, `stitch`, `Anchor`, `Anchor.mk_stitch`, `frames`, `down_zone`, `sends_wire`, `stone`, `stone_frames`); `Duo` (`join_pair`, `Anchor.prod`) |
| T4 | §4(a)–(c) | ports; mounts and drips under descent; rolls, Im_d and freeness under descent; wraps; dim f(U) = D(U, ker f), the mounted drip and its crop form | T1 | `ER/Rebase/Port` (`Ported`, `Ported.mount`, `Ported.drip_down`, `Match.roll`, `roll_down`, `free`, `drip_ker`, `drip_frames`, `Ported.wrap`); `Half` (`dim_image_leak`, `Mounts.dim_drip`, `dim_crop`) |
| T5 | §5(a)–(b) | the hem rule; the cold balance | T1 | `ER/Rebase/Hem` (`red_join`, `red_hem`); `Shrink` (`cold_balance`) |
| T6 | §6(a)–(d) | SliceOK, share and their laws; subadditivity on arcs (and its residue form); Slim, recentring; the guards | (a)–(b) T1; (c)–(d) T2 | `RC/VF/Spiral` (`SliceOK`, `share`, `slide`, `spiral`); `RC/VF/ArcSlot` (`slot_exists`, `SliceOK.share_mod`, `slot_slice`, `slot_share`); `ER/Rebase/Spiral` (`spiral_res`, `Slim`, `loft_mod`, `slim_width`, `small_num`, `recenter`); `Hatch` (`Near`, `Hatch`, `ListB`, `Board`, `Sit` and their lemmas); `Balance` (`share_compl`) |
| T7 | §7, (a)–(b) | the opening facts; bind₂ and bind; freeness, carrying, ev on restrict; power passes, injectivity, the cut identities | T2 | `ER/Rebase/Bind` (`restrict_mono`, `mass_mono`, `zone_onDouble`, `free_onDouble`, `wrap_slice`, `free_onMiddle`, `onDouble_vy`, `mount_slice`, `bind₂`, `bind`, `free_bind₂`, `free_bind`, `vx`, `vy₂`, `vy`, `ev_eq`); `Through` (`Params.pass_power`, `vx_power_inj`, `vy_power_inj`, `cut_split`, `cut`) |
| T8 | §8(a)–(f) | rank of a sum on a subobject; the twin bound; heat and its subadditivity; capacity and the second reading; the two heat bounds; the exact balance and stability | (a)–(c), (f) T1; (d)–(e) T2 | `ER/Rebase/Heat` (`dim_image_add_le`, `twin_bound`, `heat`, `heat_add`, `heat_zero`, `heat_compl`, `capacity`, `second_reading`); `Balance` (`small_heat`, `twin_heat`, `heat_bound`, `heat_eq`, `arc`) |
| T9 | §9, (a)–(e) | the preliminaries; knot₂ and knot; dimensions of ey on bindings; the kernel of ey₂ on bind₂; freeness and equalities of knots; restriction, ver₂, drips at every seat; the prefix split | T2 | `ER/Rebase/Knot` (`zero_seat`, `double_one`, `wrap_pour`, `tray_base`, `mount_ey`, `dim_eye_arc`, `knot₂`, `knot`, `dim_eye`, `ey₂_mono`, `kernel_eye`, `free_knot₂`, `free_knot`, `ey₂_eq`, `ey₂`, `ey`, `ey_arc`, `ey_eq`, `res₂`, `resY`, `ver₂_short`, `drip_pour`); `PrefixSplit` (`prefix_split`) |
| T10 | §10, (a)–(d) | carving and split cells; tight intervals; tightening; reeds; the cold and hot reeds of a synchronized cut | carving, (a)–(c) T1; (d) T2 | `ER/Rebase/Radial` (`Slot.Carve`, `SplitCell`, `tight_interval`, `split_trim`, `tighten`); `Reed` (`Reed`, `ker`, `dim_image`, `bound`, `plus`, `tight`, `stable`, `image`, `split_inj`, `split`, `Sync.res`, `Sync.cold`, `Sync.hot`, `res_canon`) |

**General statements (item 3 of the brief).** Each is a final target beside the filed clause, which
stays a final target as filed. Both are what IWC II's span portals need (C3).
- **G1. The descent dimension formula for every trace** (new clause §1(c′)). For every trace r from
  X to X′ and D ≤ X:
  dim r(D) + dim(D ⊓ ker r) = dim(D ⊓ dom r) + dim vert r.
  - *Route.* Put t = r ⊓ (D × ⊤). Its memberships (HLC III §11(a)) give vert t = vert r (as 0 ∈ D),
    dom t = D ⊓ dom r, ker t = D ⊓ ker r and range t = r(D). HLC III §11(b) gives
    dim vert t + dim dom t = dim t = dim ker t + dim range t.
  - The filed clause is the case of a partial trace (vert r = ⊥). D = ⊤ gives
    dim range r + dim ker r = dim dom r + dim vert r. Status T1.
- **G2. Matching preservation without partiality** (new clause §2(a′)). Say that (f, f′) keeps
  matching along traces r from X to X′ and s from Y to Y′ if x ~_r x′ gives f(x) ~_s f′(x′) at
  every precision; Sends(r, s, f, f′) is this with r and s partial.
  - *Claims.* (id, id) and (0, 0) keep matching; the pairs that keep matching are closed under
    sums, negatives and differences, and under composition along a third trace; keeping matching
    gives f′(down_r D) ≤ down_s(f D) and down_r(f⁻¹D) ≤ f′⁻¹(down_s D) for all D.
  - *Route.* Memberships, as in the filed §2(a), with §1(a)'s first sentence (matches add, negate
    and subtract; 0 ~ 0), which holds for every trace.
  - The filed clauses are the partial case. Uniqueness of f′ (filed §2(a)) needs partiality and
    stays there. Status T1.

No other filed statement is a special case of a more general one that the sources support:
- §§1–5 hold for every length category, gauge and plates of the framework, and the small index
  types of §§3(c), 5(b) are the framework's.
- §6(b) and §10(a)–(b) are stated for values in R_G with the legality that lets Part III §7(b)
  telescope internally. Without it they fail over a non-archimedean ordered field: on [0, 1] in
  ℝ(ε) (ε > 0 infinitesimal), f(x, y) = −ε·st(y − x) is additive, −f(x, y) ≤ (y − x)² for x < y,
  and f(0, 1) = −ε < 0. So the filed form is the general one; the real forms are classical
  comparisons (standard forms below; YoungIntegrationAndRoughPaths §2.1,
  SubadditiveAndMultiplicativeErgodicTheorems §1.1, as filed).
- §§6(c)–(d), 7–10 are stated for every rooted plates and synchronized cut. The constants of §6(d)
  (Ej_30, Ej_54) are the definitions of the rebased sheets' guards, as the library has them.

**Standard forms for `Suggested.lean` at the pins.** Each checks a statement of this part at the
standard level, over Mathlib alone. None is a separate target.
- *§1(c) and G1 for vector spaces.* K a field; V, V′ finite-dimensional; r a K-submodule of
  V × V′; D a submodule of V; with dom r = image of r under the first projection, ker r = preimage
  of r under v ↦ (v, 0), vert r = preimage under v′ ↦ (0, v′), r(D) = image under the second
  projection of r ⊓ (D × ⊤). Claim: finrank r(D) + finrank(D ⊓ ker r) = finrank(D ⊓ dom r) +
  finrank(vert r).
- *§8(a) for linear maps.* For f, g : V →ₗ[K] W and a submodule U of V:
  finrank (U.map (f + g)) ≤ finrank (U.map f) + finrank (U.map g).
- *§10(a) over ℝ.* For f : ℝ → ℝ → ℝ, a < b and C ∈ ℝ: if f(a, x) + f(x, y) ≤ f(a, y) for
  a < x < y ≤ b and −f(x, y) ≤ C·(y − x)² for a ≤ x < y ≤ b, then 0 ≤ f(a, b). (Route: subdivide
  [a, b] into n equal pieces; the sum gives f(a, b) ≥ −C(b − a)²/n for every n ≥ 1.)

None of the headlines (§§1–10 proper) is statable at the pins: length categories, rolls, free
bars, plates and pages are definitions of board designs not yet written (Risks R1).

## Suppliers

**On the board (designs, or Part III's submitted triage; none is in the merge order yet; this
part follows all of them).** I read each cited section in its filed text and checked the content
this part uses (report).
- RestrictionToSynchronizedIntervalsPartIII (#42329, triage submitted): §7(b). Its brief lists this
  part as a consumer.
- HyperfiniteLengthCategories (#42849), HyperfiniteLengthCategoriesPartII (#42868),
  HyperfiniteLengthCategoriesPartIII (#42875), HyperfiniteLengthCategoriesPartVI (#42895): the
  sections under Scope. HLC VI's brief lists this part's §§14, 14(a).
- RestrictionSpacesOfStations (#42910), RestrictionSpacesOfStationsPartII (#42933),
  RestrictionSpacesOfStationsPartIII (#42932): the sections under Scope. Their briefs list this
  part's ids; RSS II's list omits §6 and §19(a)–(b), and RSS III's omits §5(e), all of which exist
  in their filed texts (report).

No filed text of these suppliers cites this part or a later part of this family, so there is no
cycle.

**On main (comparisons, not inputs).**
- SpectralSequencesAndConvergence §1.1 (subquotient presentations; Tau Ceti
  `TauCeti.SubquotientPresentation`): §§1–2 (C4).
- YoungIntegrationAndRoughPaths §2.1 (the uniqueness clause of the sewing lemma) and
  SubadditiveAndMultiplicativeErgodicTheorems §1.1 (Fekete): §10, as filed.

**In open pull requests (comparisons).** DimensionModulesAndDefinableSubspaces (#7645, merge
position 11) §§3.4, 4.1, 4.6: §2, as filed. Its Part II (#7646) §12.1 is another object (C4).

**Libraries** (each name found at the pin).
- Mathlib: `LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`,
  `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `Submodule.existsUnique_from_graph` (C4);
  `LinearMap.rank_add_le` (§8(a)); `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`
  (radial views, RSS §11's Classification, used in §§8, 10); `le_of_forall_pos_le_add` (C8);
  `LinearMap.finrank_range_add_finrank_ker` (standard forms).
- Tau Ceti: `TauCeti.SubquotientPresentation` with `image`, `preimage`, `orderIso`, `MapsTo`,
  `mapInduced`, `mapInduced_unique`, `mapInduced_comp`, `MapsTo.Z_le_pullback`,
  `MapsTo.B_le_pullback` (C4).

**Additions.** None. The filing asks no supplier for an addition and says so ("nothing is added
elsewhere", §2). I searched for a home of the relation calculus that would make one natural: HLC
III §§11, 14 state relations and the concrete quotient but no framing relation and no descent
dimension formula; Mathlib and Tau Ceti have the lengthless forms only (C4).

## Consumers

- **RestrictionToSynchronizedIntervalsPartVI** (#42332): the ids of C1. It takes the slot bindings
  and their freeness (§9), the exact balance (§8(f)), the reeds (§10), shares and recentring (§6),
  the crop form (§4(c)), and names §1 as the place where M1's restriction of a predicate to a
  subquotient (proof of Theorem 3.80) is compared.
- **RestrictionToSynchronizedIntervalsPartVII** (#42333): the ids of C1. Its §1 frames the rebased
  hot objects by the stones of §3(d); its §§2, 5 build the rebased printing by the stitch and port
  calculus and the etched maps (§§2–4); its pages descend z's clauses by §2, with the cold balance
  §5(b) for ColdPage (2).
- **InternalWeakCurvesPartII** (#42778), if its triage adopts C3: §§1(a)–(c), 1(c′), 2(a′).
- Parts I–IV and VIII do not cite this part. Through Parts VI–VIII the family's end goals
  (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing in open pull requests,
  TateShafarevichFiniteness on main) are named in the filed "why" only; they are not consumers of
  this part.

Merge order: after the board suppliers above, in the order their briefs set (HyperfiniteLengthCategories
I–III and VI, RestrictionSpacesOfStations I–III, RestrictionToSynchronizedIntervals, its Part III);
before Parts VI and VII of this family, and before InternalWeakCurvesPartII if C3 is adopted.

## Sources

All three are recorded in `sources.toml`. The sources service fetched each from the repository's
own pages (licence class author-page; Apache-2.0; machine-written, not refereed). The keys are those
of the other briefs of these families. No text is missing; `needs-references.toml` is not written.

| Key | Work | Locators | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Definition 16.12 and Theorem 16.13 (p. 443); §16.4 with §16.4.2 (p. 451); §16.4.3 (pp. 452–453); Theorem 18.10(3) (p. 490) | Manuscript lines of §§1, 8, 9, 10 |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | Theorem 3.80 (p. 102); its proof in §3.7.5 (p. 103) | Manuscript line of §1 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI` at commit 25d68c0 | the files and declarations of the Final targets | the routes, consulted as text |

- Printed page numbers equal the PDF page positions; I read the running heads of each page cited.
- No book or paper is cited, and none is needed: every route is written from the cited sections
  and Mathlib.

## Risks

- **R1. Foundations on the board.** Every object rests on board designs not yet written: the
  hyperfinite framework (HyperfiniteLengthCategories I–III, VI), plates, pages and synchronized cuts
  (RestrictionSpacesOfStations I–III), and Part III's interval rule. At the pins `Suggested.lean`
  can state only the standard forms; the design can be written now against the filed numbers (C9)
  but merges after them.
- **R2. The shared calculus (C3).** If IWC II's triage or design does not adopt C3, the same facts
  are stated twice, in two encodings, from two library files. Nothing in this part changes; the
  fallback is a Classification line in each.
- **R3. Size and letters.** Ten sections with many clauses, and a filing that reuses D, s, t, p,
  m, w, M and B (C5). The design renames Layer 1's local letters and keeps the filed numbering
  (C1).
- **R4. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library. The manuscripts are comparisons only, never on a route. Triage checked the routes named
  in C7 by hand and found no error; T2 clauses keep the library's own side conditions.
