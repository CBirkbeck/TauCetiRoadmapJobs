Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartII
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part II: internal residues and matrices, the fixed sizes of the lane layout, packets and the block action, block-triangular integer groups and painted permutations, the number field of an environment, the camp, filings, docks, the sound scan, the stage of a filing and the statement of the arrangement

This target was filed as board issue #42328. The filed text (`packages/RestrictionToSynchronizedIntervalsPartII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict, the
conventions C1–C11 and the general statements G1–G3 that bind the design. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartII.md`) records the searches and the checks.

The most important items:
- **C1.** Three open targets cite this part by its filed numbers: Parts VII and VIII of the family
  and LocalDifferentsThroughEmbeddings (#42586, §8). Keep the numbers readable, and keep the item
  numbers of §15 (Part VIII cites items 3–8).
- **C5 with G1.** The class PlaceAPI is stated in LocalDifferentsThroughEmbeddings §8(b), and that
  target's Needs line cites this part's §8. So this part must not import the class. Write the
  hypothesis of the filed §8(c)–(e) as the two propositions it uses. Both are theorems: the inertia
  criterion (RestrictionSpacesOfStationsPartIII 2(c′), from its triage) and the root-discriminant
  bound, which this part states as a new §8(f) from ExplicitNumberFields §0.7. So §8(c′)–(e′) hold
  without any class (G1).
- **C3.** The first clause of §2(a) is HyperfiniteLengthCategoriesPartII §14(a). Cite it there and
  do not state it again.
- **C4 with G2.** The wreath product that §7(c)'s route uses is `TauCeti.WreathProduct` in the
  pinned Tau Ceti, not ArithmeticDynamics §5.36, which is a theorem about tree automorphisms. The
  isomorphism of painted permutations onto it becomes a stated clause, §7(c′).
- **G3.** The payload group of §6(b) is stated over ℤ. The same group exists over every ring R, and
  the design states that form beside the filed one.

## Scope

**The family.** RestrictionToSynchronizedIntervals has eight parts. This target is Part II.

| Part | Roadmap | Target | State | Subject |
| --- | --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | #42327 | claimed, no triage file yet | losses and proximal points, minting, stations, portals and renders, the rendering contract, albums |
| II | RestrictionToSynchronizedIntervalsPartII | #42328 (this) | | sizes, packets, the station field, filings, docks and archives, the sound scan, the stage, the statement of the arrangement |
| III | RestrictionToSynchronizedIntervalsPartIII | #42329 | available | rank sums of pencils, vanishing of readings, stability and length of cuts |
| IV | RestrictionToSynchronizedIntervalsPartIV | #42330 | available | hearing slot evaluations, branch stability, meshes, the guard theorem, radix synchronization |
| V | RestrictionToSynchronizedIntervalsPartV | #42331 | available | subquotients by traces and frames, bindings of a synchronized cut |
| VI | RestrictionToSynchronizedIntervalsPartVI | #42332 | available | slot bindings, suffix saturation, spreads, joints, lens bindings |
| VII | RestrictionToSynchronizedIntervalsPartVII | #42333 | available | the rebased trial, good cuts, the gain law, mesh sales, nets, the upgrade |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | #42334 | available | transfer along a chute, the flux request, the station from an answer, proofs of the headlines |

The family restates the source collection's Lean development behind its restriction theorem. The
manuscript counterpart is OAI26BSD Theorem 3.82 "Restrictions and optimization in one system"
(p. 107). The family has three headlines:
- soundness of the rolling (Part VIII §19);
- the arrangement: stated here (§14(b)) and proved in Part VIII §20 from five hypotheses;
- the closing statement that composes the family's stages (Part VIII §21).

**What this part contributes.** It proves no headline. It states:
- the statement of the arrangement, Arranges (§14(b)), as a proposition;
- every object that statement mentions and that no supplier owns: filings (§10), docks (§11) and
  the history of a trial (§14(a)), with the sound scan of a rolling family (§12);
- the data a filing carries and the bounds that make its lane type testable:
  - the fixed sizes (§2), the rack and the deck (§3), packets and cells (§4) and their
    log-cardinalities (§5);
  - payload matrices (§6), and the painted permutations and actors (§7) of the lane layout;
  - the station field of an environment with its staff (§8) and the camp of scales (§9);
- the stage of a filing, a soundstage of InterpolationAtRetainedPlacesPartII §1 whose finish is the
  filing's parameters (§13).

**Why `part-ii`.**
- No roadmap on main, in an open pull request, on the board or in the pinned libraries owns these
  objects (report, "Searches").
- The target continues Part I of its family in the same direction. Its Scope says that, among the
  parts of its roadmap, it rests on Part I only (§§12, 15, 18 there).
- Parts VII and VIII cite it.
- The other families on the board are arranged the same way: Part I gets the verdict `design` and
  the later parts get `part-ii` on Part I (RestrictionSpacesOfStations, InterpolationAtRetainedPlaces,
  HyperfiniteLengthCategories).
- The filed name fits.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board (report).
- *Parts I and III–VIII of this family* restate other files:
  - Part I: `Desk/{Album, Luxury}`, `ER/Low`, `RC/Flags`, `RC/HX`, `RC/Rich`, `RC/NSA/Pocket`, `RC/Rectangle`;
  - Part III: `ER/Down/Pencil`, `ER/Dense`, `RC/Lens`;
  - Parts IV–VII: `ER/Rebase`, `RC/VF`;
  - Part VIII: the other `Desk` files, `Arrow`, `Shuttle`, `Production`.

  Part VIII only *locates* `Desk/Result.lean`, whose statement this part restates (§14(b)). No file
  restated here is restated there.
- *InterpolationAtRetainedPlacesPartII §1* owns soundstages, their limits and `finish`. §13 here
  builds one soundstage and cites it. The camp (§9) fixes the same scale constants as its §1(a),
  (c); C9 settles the names.
- *HyperfiniteLengthCategoriesPartVI §13(e)* owns packets on a type, lanes and relay. §4(d) uses
  them for the reel. The block action of §4(b) (`XTR/AEP/Act.lean`) is restated by no other target.
- *RestrictionSpacesOfStationsPartIII §2* proves the inertia criterion without PlaceAPI (its 2(c′)).
  *LocalDifferentsThroughEmbeddings §8* states the class. Both are cited, as C5 says.
- *Homonyms, not overlaps*:
  - "rack" (InterpolationAtRetainedPlacesPartIII §2);
  - "panels" (InterpolationAtRetainedPlacesPartIII §20, ObstructionToMixingPartII);
  - "cells" (RestrictionSpacesOfStations §6, SimultaneousArithmeticRealization);
  - "concert" (InterpolationAtRetainedPlacesPartIII §10, against EGF §9(b), which §14(b) uses);
  - "deck" and "radio" (PressureLawsAndTaggedPacketsPartV);
  - "stage" (InterpolationAtRetainedPlacesPartII; HyperfiniteLengthCategories §4).
- *Libraries.* Neither pinned library has internal (hyperfinite) residue rings or matrices,
  filings, docks or the sound scan. The classical ingredients are in Mathlib and Tau Ceti and are
  cited (C12).

**What this part owns, worked back from §14(b).**
- The statement (§14(b)) quantifies over filings, concerts and docks, and asks for an album and a
  history. So it needs:
  - filings (§10);
  - docks on the parameters of a filing (§11);
  - the history of a trial (§14(a)), which in turn needs the sound scan (§12).
- A filing carries an environment, the effective prime count, a type Spect, a staff and K0. Its
  parameters need:
  - the station field and the staff of an environment (§8), which needs the job and master grid of
    §3(c);
  - the camp's settings (§9). The settings need the lanes Spect ×ᵢ (Active ×ᵢ Pack). Active is built
    from the actors of §7(d), and the size bounds that make the lanes testable come from §§3–5 and
    §9(d).
- The actors are tiles times cells, so they need:
  - cells, which are registries with an observed pod (§4);
  - the moves acting on cells, built from payloads (§6) and painted permutations (§7).
- §13 joins a filing to the interpolation family: its stage is a soundstage whose finish is the
  filing's parameters. Part VIII §20 uses it.
- §15 compares the part with the manuscript and states nothing.

**Layers.** The filed layer titles are library words. The design names each layer by its
mathematics and keeps the filed section numbers (C1). Recommended:

| Layer | Filed § | Recommended title | Content |
| --- | --- | --- | --- |
| 1 | 1–5 | Internal residues and matrices, fixed sizes, and the cell types of the lane layout | transferred ℤ/n, grids and matrices; fixed sizes from the scale sequences; the rack, master grid and deck; packets, the block action and cells; log-cardinalities and testability |
| 2 | 6–7 | Block-triangular integer groups and painted permutations acting on cells | panels and payloads; integer matrices acting on vectors of an abelian group; painted permutations, moves and actors |
| 3 | 8–11 | The number field of an environment, the camp of scales, filings and docks | station field and staff; the camp, its menu, the high slot and the lane layout; filings; docks and archives |
| 4 | 12–14 | Joint ranks of restriction rays, the sound scan, the stage of a filing and the statement of the arrangement | fluency and the sound scan; the stage; the history of a trial and Arranges |

**Order.** Each layer uses earlier ones:
- §3 uses §§1–2, and §4 uses §§1 and 3;
- §7 uses §§3–6;
- §9 uses §§2–3, 5 and 7–8, and §10 uses §§2, 5 and 8–9;
- §13 uses §§8–10, and §14 uses §§10–12.

The filed order is the one these dependencies force.

**Imported by name and section, never restated:**
- HyperfiniteLengthCategories: ★, transfer, internal types and maps, |·|ₕ and [n] (§§4–6); index data
  (§7(d)); testable types (§8); legality (§§9–11).
- HyperfiniteLengthCategoriesPartII: orders of magnitude, scales, moderate and tiny (§§1–2); small
  types (§7); light sets (§12); the scale sequences, the horizon, the exponential gap and internal
  permutations (§14(a)–(f)).
- HyperfiniteLengthCategoriesPartIII: maps and rank (§12); hyperfinite products (§15(c)).
- HyperfiniteLengthCategoriesPartVI: packets on a type, lanes, relay (§13(e)).
- RestrictionSpacesOfStations: kits and Calibrates (§4); station fields and internal primes (§5);
  stamps and slots (§6); ambient data, settings and station parameters (§7).
- RestrictionSpacesOfStationsPartII: live slots (§1); local families (§2); motors, liners, chassis
  and sheets (§4); printings, plates and Flies (§§6–7); the price page (§13); pages, trials and
  factories (§16(a)); the gauge law (§18(c)).
- RestrictionSpacesOfStationsPartIII: the inertia criterion (§2, as 2(c′) of its triage); grid
  actions (§7); rooted plates, spans, amounts and rebased sheets (§12); rolling families and trials
  (§13).
- EllipticCurveEnvironments: grids G_n ⊂ T² (§1(b)); bases (§12); adequate fields, environments,
  jobs and S_k (§13(a)–(d)).
- InterpolationAtRetainedPlacesPartII §1: stage data, soundstages, finish.
- ExtractionOfGaussianFlags §9(b): concerts.
- RankAndOrderOfVanishing §4.1: the effective prime count P(1/2).
- ExplicitNumberFields §0.7: Serre's bound, in root-discriminant form, at base ℚ.
- RestrictionToSynchronizedIntervals (Part I): stations, anchorages and pockets (§12); scopes, kit
  parts and renders (§15); albums (§18).
- Mathlib and Tau Ceti: the names in C12.

**Not in this part.**
- *The proof of the arrangement.* Part VIII §20 proves it from five hypotheses. The Scope names them
  in prose only (C8).
- *The proof that every rooted plate has a sound rolling family that passes the sound scan.* That
  is Part VIII §19.
- *Calibrates* (RestrictionSpacesOfStations §4). It is a hypothesis of §8(e). No roadmap proves it
  (C6, Risks).
- *The class PlaceAPI as a definition* (LocalDifferentsThroughEmbeddings §8(b); C5).
- *The rendering contract* (Part I §17). It is a hypothesis of Part VIII's theorems, not of anything
  here.

### Conventions (binding on the design)

- **C1, section ids.** These open targets cite this part by its filed numbers, as read in their
  issue texts. Every id they cite exists in the filed text.

  | Citer | Filed sections cited |
  | --- | --- |
  | RestrictionToSynchronizedIntervals (#42327) | §14(b) (Scope) |
  | RestrictionToSynchronizedIntervalsPartIII–VI (#42329–#42332) | §14(b) (the family's Scope paragraph) |
  | RestrictionToSynchronizedIntervalsPartVII (#42333) | §12 (ray, fluency; SoundScan in its §(c)) |
  | RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§8 (the internal square root of −1, §8(a)), 10–11, 11(a), 11(c), 12(b), 13, 14, 14(b), 15 (items 3–8) |
  | LocalDifferentsThroughEmbeddings (#42586) | §8 (Needs line; "fields 2 and 8, each with a classical proof") |

  - *Recommended:* the minor id is the filed number, as every triage in the neighbouring families
    arranges it. Layer 1 gives 1.1–1.5, Layer 2 gives 2.6–2.7, Layer 3 gives 3.8–3.11 and Layer 4
    gives 4.12–4.14.
  - §15 states nothing. It becomes a closing subsection, "Relation to the manuscript", with its
    eight numbered items kept as numbered (Part VIII cites items 3–8). It is not a `### k.n`
    target.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.5, 2.1–2.2, 3.1–3.4 and 4.1–4.3.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. Clause letters
    stay. The new clauses take primes or the next free letter: G1 gives §8(c′), (d′), (e′) and
    §8(f); G2 gives §7(c′); G3 gives §6(b′).
  - Keep as names the library words that consumers use: filing, params, paramsAt, lanes, Spect,
    staff, camp, menu, dock, shell, mooring, station, archive, main, fluency, ray, SoundScan, stage,
    finish, History, Arranges, Active, Pack, Actor. Rename only as C10 says.
- **C2, citations of the sources.**
  - The manuscript OAI26BSD (M1) is cited by printed number and printed page, read from the running
    heads: §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86),
    Definitions 3.63 and 3.64 (p. 87), Theorem 3.65 (p. 88), Theorem 3.75 (p. 96), Theorem 3.80
    (p. 102), Theorem 3.82 (p. 107). It is never cited by lines of build/main.tex, which the filing
    used.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range lies inside its file and encloses the declarations below
    (report). Library names are written in plain type, so that the gate does not read them as
    pinned-library names. RC = `RankCircuits`, ER = `EllipticRank`.

    | § | Files: declarations |
    | --- | --- |
    | 1 | RC/HZMod: HZMod, HZMod.finite, HZMod.val, HZMod.card; RC/HGrid: HGrid, HGrid.finite, HGrid.val, HGrid.card; RC/Grid/Matrix: HMatrix, entry, ext, mul, hdot, hcol, hrow, htrans, hmvec, hsingle, hdet, hmvec_mul and the apply lemmas; RC/Grid/GL: HGL, hm, hm_injective, hm_one, hm_mul |
    | 2 | RC/Igneous/Numbers: powerN, U, W, T, J, copies, m, breadth, noiseCut, seedCap, pencilWidth (each with its ℕˢ copy and cast), frameCap, clockCap, anchorFreq, gS, expGap, expU, expJ, expU_gap, expJ_gap, log_expU, log_expJ, Q_expU_gap, expU_expJ_gap, expU_large, expJ_large and the rest of the file; RC/Igneous/Giant: topS, spire_cloud |
    | 3 | RC/Igneous/Rack: RadioCfg, radioCfg, Rack, its types, rack and the counts; RC/Igneous/Job: job, depthN, masterN, primeBase, master, primeLog, log_master, master_size; RC/Igneous/Deck: stride, step, cut, height, side, side_cut, level, log_step, step_size, log_cut, log_side, cut_size, side_eq; RC/Frames/Size: radius, bins, length; RC/Freeze/Tile: tileCount, Tile, frameRadius, frameRadius_bound, tileCount_bound, tileCount_log, tileCount_sparse |
    | 4 | RC/Igneous/Packet: Marks, Bits, Letter, Letters, Dummy, Soundings, Annex, Packet, Registry, Dirt, Coin, Bank, Feed, Feedstock, wordLength, Button, Blob, Reel, feed, repeater, encode, Pod, radioIn, hearPod, Cell, signal, chop, modulate, advance, advance_add, cellShift, observe, observe_cellShift, packCell, cell_ext and the internal forms; ER/Oscillator/Radio: the radio sizes, Feedstock, Button, Blob, Reel, hear; ER/XTR/AEP/Act: copies, Block, place, onBlock, act, act_place, hact, hact_one, hact_mul |
    | 5 | RC/Ramp/Size: info and its laws (info_prod, info_array, info_zmod, info_grid), the info bounds (info_packet_bound to info_cell), card_limits_step, info_testable |
    | 6 | RC/Marker/Panels: Payload, panels, panels_mul, panels_inv, panels_one, mat, mat_mul, mat_inv, mat_injective, the group instance |
    | 7 | RC/Marker/Packet: stir, stir_one, stir_mul, zsmul_grid_congr, Paint, hue, repaint, paintPacket, tug, modulate_repaint, paint_advance, paintCell, paintCell_shift, observe_paintCell; RC/Marker/Move: PaintedPerm, Move, moveTile, moveMat and its laws, move, moveCell, movePacket, moveTug, moveCell_shift, observe_moveCell; RC/Marker/Col: the instance at its line; RC/Archive/Actor: ensemble, Actor, Stroke, actorShift, moveActor, moveStroke, moveActor_shift, actor_log, actor_card |
    | 8 | RC/Archive/Field: Job.nf, field, field_complex, field_i, deg_est, field_deg, job_unram, Staff, field_rd, field_ram, staffed; RC/Place/API: PlaceAPI (fields unram_iff, rdLog_le) |
    | 9 | RC/Archive/Bands: Camp, roof, u, r, h, G, sharp, T, n, primes, mem_primes, standard_mem, settings, bad_mem; RC/Archive/Frequency: wickRatio, stampSlot, hiSlot, good_hi; RC/Leaf/Platform: EPR; RC/Archive/Pack: Active, Facade, the copies, addrPow, Pack, Addr and their bounds, pack_card |
    | 10 | RC/Archive/Foundation: Filing, ambient, paramsAt, lanes, params, spect_card, lanes_card |
    | 11 | RC/Archive/Record: Shell, Moor, Dock, Dock.station, Dock.ofStation, Archive, main |
    | 12 | ER/Down/Fluency: rayCanon, legal_rayCanon, fluency; ER/Down/SoundScan: SoundScan |
    | 13 | ER/Down/Stage: stage, finish_stage |
    | 14 | ER/Desk/History: History; ER/Desk/Result: Arranges |
    | located only | RC/Place/Complete: placeAPI; RC/Analytic/PNT: Effective; ER/Desk/Premium: luxury; ER/Desk/Finale: arranges |

- **C3, HyperfiniteLengthCategoriesPartII §14.**
  - The first clause of §2(a) (1 ≺ x and x > 0 give 1 ≺_x exp x) is HLC-II §14(a). Cite it; do not
    state it again.
  - The second clause (the exponential gap without 2 ≤ exp x, under 1 ≺ y) and the third (the form
    in logarithms) are not stated there. They are owned here, as corollaries of HLC-II §14(a).
  - The comparisons (C1)–(C5) of the filed conventions are HLC-II §14(b)–(e), and (C5) is §14(a).
    Every route cites the clause it uses.
- **C4, the wreath product.**
  - ArithmeticDynamics §5.36 is the wreath recursion for automorphisms of rooted trees. It *uses*
    the wreath product; it is not where the product is defined.
  - The group that §7(c)'s route needs is `TauCeti.WreathProduct M T`, the semidirect product
    (T → M) ⋊ Perm T. Its law in coordinates is `TauCeti.PermutationWreathProduct.mul_left` and
    `TauCeti.PermutationWreathProduct.inv_left`, with the convention (a, q)·(b, r) =
    (a·(b∘q⁻¹), qr).
  - The route cites these declarations (G2). ArithmeticDynamics §5.36 may stay as a comparison,
    with no Needs edge.
- **C5, PlaceAPI.**
  - The class is stated in LocalDifferentsThroughEmbeddings §8(b) (#42586), and that target's Needs
    line cites this §8. Importing the class here would make a cycle.
  - The filed §8(c)–(e) keep their statements. Their hypothesis is written as the two propositions
    they use (the Lean's fields `unram_iff` and `rdLog_le`), each stated in the section:
    - the inertia criterion: for K Galois over ℚ, a prime p and v : K → ℂ_p, p ∤ disc K exactly
      when every σ ∈ Gal(K/ℚ) that is inertial at v is the identity;
    - the root-discriminant bound: for K Galois over ℚ and a finite set s of primes outside which
      K is unramified, R_K ≤ log[K:ℚ] + Σ_(p∈s) log p.
  - The class name and the library's term for it (RC/Place/Complete, placeAPI) appear only in Source
    and Classification lines.
  - With G1 both propositions are theorems, so (c)–(e) follow from (c′)–(e′).
- **C6, Calibrates.**
  - RestrictionSpacesOfStations §4 defines Calibrates. Its triage (C7 there) records that no part
    of that family proves it and no other board target does.
  - §8(e) and (e′) keep it as a hypothesis. The arrangement does not need it: a filing carries its
    staff as a field.
  - A Check in §8 or §10 says what depends on it: that filings exist at all (Risks).
- **C7, the deep term P.**
  - The field `effective` of a filing is RankAndOrderOfVanishing §4.1's P(σ) at σ = 1/2 (the
    library's PNT.Effective). Cite §4.1 by its statement.
  - Clauses (b) (from `RiemannHypothesis`) and (c) (P(1/2) holds, by
    GeneralizedRiemannHypothesisFromWindowBounds §5.2) are named in prose.
  - No proof in this part reads the field.
- **C8, citations in the Scope only (prose, no Needs edge).** The five hypotheses of Part VIII
  §20 and where they are proved:
  - VerticalFluxReductionPartII §3(b), proved in VerticalFluxReductionPartIII §18;
  - ExtractionOfGaussianFlags §9(e), proved in §14(e) there;
  - Part I §17;
  - Part VIII §19;
  - InterpolationAtRetainedPlacesPartIII §11(f), proved from hypotheses in
    InterpolationAtRetainedPlacesPartV §27.

  Also in prose only: Part VIII §§20–21, LocalDifferentsThroughEmbeddings §8(b), ER/Desk/Premium
  (luxury) and ER/Desk/Finale (arranges). Only these sections of the five suppliers named above
  are prose; ExtractionOfGaussianFlags §9(b) (concerts) is on §14(b)'s Needs line. No Needs line
  names a consumer.
- **C9, the camp and InterpolationAtRetainedPlacesPartII §1.**
  - The camp's scales are the constants of IRP-II §1(a), (c): u = QS_(2·10^8) (U there),
    r = QS_(3·10^8) (R), h = QS_(4·10^8) (H), G = SlackS_(6·10^8) (floorG), sharp = EjS_54 (ceilG)
    and T = QN_(7·10^8).
  - The design names them by those ids and cites IRP-II §1(a), (c) for them, rather than defining
    the same constants a second time.
  - The camp owns its own data: roof = Q_(10^8), the menu (lightness at u, every standard prime,
    ★𝔅) and the settings at (E, L).
  - The comparisons that RSS-I §7(c) requires are written once, in §9(a)'s T1 route. IRP-II §1
    lists them only inside a T2 route, not as stated clauses, so this is no duplicate.
  - §13's equality finish(stage z) = params(z) holds by definition (finish_stage is rfl).
- **C10, names.** The Conventions record each homonym once and keep the symbols distinct within a
  section:
  - T, the radius U^922 of §2, T = QN_(7·10^8) of the settings (§9), and a type T in §7(c);
  - U = Q_0 of §2, against U = QS_(2·10^8) of IRP-II;
  - copies = Q_450 of the rack (§§2–3), against copies = ⌊#P/(#S)^B⌋ of the block action (§4(b));
  - K = 510000000, the index type K of §6, and number fields K in §8;
  - S = expJ(3), and the types S, P of the block action;
  - d = ℓ^k of a job, and the argument d of radius, bins and length (§3(e));
  - "packet": the Packet of §4(a) (marks, bits, letters, dummy, annex), and the packets on a type
    of HLC-VI §13(e) (a Blob is a packet on Button). The manuscript's "working packet" (Definition
    3.63) is the second;
  - "concert": EGF §9(b), which §14(b) uses, not the concert of InterpolationAtRetainedPlacesPartIII
    §10;
  - "cell" (§4(b)), against the cells of RestrictionSpacesOfStations §6;
  - "stage", "deck", "rack", "panels", "radio", "dock": the homonyms listed under Scope.
- **C11, statuses as filed.**
  - §§1–7 and §§9–11: definitions, with T1 statements. §8(a) is T1; §8(c)–(e) are T1 given the two
    propositions of C5.
  - §12 and §14: definitions. §13: definition, with T1.
  - New clauses: §8(f), (c′), (d′) are T1; (e′) is T1 given Calibrates. §7(c′) and §6(b′) are T1.
  - Every T1 inequality among the scales is written out, as the filing does.
- **C12, library names to cite.**
  - Mathlib:
    - permutations along an embedding: `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply`,
      `Function.Embedding.nonempty_of_card_le` (§4(b));
    - block matrices: `Matrix.fromBlocks_multiply`, `Matrix.fromBlocksZero₂₁Invertible` and
      `Matrix.invOf_fromBlocks_zero₂₁_eq`, the last giving the inverse of a block upper-triangular
      matrix exactly as §6(a) states it;
    - groups: `Matrix.GeneralLinearGroup`, `SemidirectProduct`;
    - counting and number fields: `ZMod.card`, `Nat.clog`, `NumberField.Embeddings.card`,
      `NumberField.not_dvd_discr_iff_isUnramifiedIn` (G1).
  - Tau Ceti: `TauCeti.WreathProduct`, `TauCeti.PermutationWreathProduct.mul_left`,
    `TauCeti.PermutationWreathProduct.inv_left` (G2).

### General statements (binding)

- **G1. §8 without PlaceAPI.**
  - *New §8(f), the root-discriminant bound.* Let K be Galois over ℚ and s a finite set of primes
    such that every prime outside s is unramified in K. Then
    R_K ≤ log[K:ℚ] + Σ_(p∈s) log p.
    - Route: ExplicitNumberFields §0.7, root-discriminant form, at the base ℚ (ρ_ℚ = 1), gives
      R_K ≤ (1 − 1/[K:ℚ])·Σ_(p | disc K) log p + log[K:ℚ].
    - Every p dividing disc K is ramified (`NumberField.not_dvd_discr_iff_isUnramifiedIn`), so it
      lies in s, and the terms are nonnegative.
    - This is the field LocalDifferentsThroughEmbeddings expects this section to state.
  - *§8(c′).* For every job j of E and every prime p ∉ 𝔅, p ∤ disc S_k. No hypothesis.
    - Route: S_k is Galois (EllipticCurveEnvironments §13). It is unramified at p in the inertial
      sense of ECE §13(a)–(b).
    - The inertia criterion, RestrictionSpacesOfStationsPartIII 2(c′)(i), turns that into p ∤ disc.
  - *§8(d′).* rd(field E) is moderate at QS_200, and Ram(p) implies p ∈ ★𝔅 for every internal
    prime p. No hypothesis.
    - Route: the filed route of (d), with §8(f) and (c′) in place of the two fields.
  - *§8(e′).* Given Calibrates only, E has a staff.
  - The filed (c)–(e) stay final targets as filed (C5).
  - If the design of RestrictionSpacesOfStationsPartIII numbers the inertia criterion differently,
    cite it by its README id. If that design has not stated it when this design is written, write
    the hypothesis of (c′) as the criterion itself, named, and say where it is proved.
- **G2. Painted permutations are a wreath product.**
  - *New §7(c′).* For every type T and group M, the map (π, c) ↦ (c∘π⁻¹, π) is a group isomorphism
    from the painted permutations of T with paints in M onto `TauCeti.WreathProduct M T`.
  - The filed route calls this "known" and computes the image of a product. Make it a clause.
  - The group laws of painted permutations then come from it, and so do the moveMat laws of §7(c)
    (the paint component of a product and of an inverse).
  - The filed §7(c) stays as filed, in the Lean's convention.
- **G3. Payloads over every ring.**
  - *New §6(b′).* Let R be a ring, and I, K finite types with decidable equality. Pairs
    (bend ∈ GL(I, R), delta ∈ R^(I×K)) form a group under the filed law. The map
    mat(s) = panels(bend, delta, 1) is an injective homomorphism into GL(I ⊔ K, R). Its image is the
    block upper-triangular invertible matrices whose lower right block is 1.
  - Route: the filed route of (b), with §6(a), which is already stated over every ring.
  - The filed §6(b), over ℤ, stays a final target. It is (b′) at R = ℤ.
  - The image description is the converse of mat's values. It follows from `Matrix.fromBlocks_inj`
    and the inverse formula of §6(a).

## Final targets

Hypotheses and notation are the filed ones. Every Lean locator below is a file of OAI26lib (C2).

1. **§1 (T1).** Over the internal types of HLC:
   - ℤ/n and G_n are the transfers of `ZMod n` and of ECE's grid. For n ≠ 0 they are internally
     finite with |ℤ/n|ₕ = n and |G_n|ₕ = n².
   - HMatrix(I, J, R) = ★Matrix(I, J, R) carries the transferred algebra:
     - entries, pointwise operations and modules, needing no index data;
     - products, the semiring or ring of square matrices, dot and matrix–vector products, single
       vectors and the determinant, each needing index data on the contracted or indexing types, as
       filed.
   - HGL(I, R) is a group with an injective homomorphism into the square matrices.
   - (RC/HZMod, RC/HGrid, RC/Grid/Matrix, RC/Grid/GL.)
2. **§2 (T1).** The fixed sizes and their ℕˢ copies are defined as filed, and (a)–(d) hold:
   - (a): the first clause is cited (C3);
   - (b): the gaps between the expU and expJ, and against Q_i;
   - (c): expJ(10^6) is far below H and below every Cloud_i;
   - (d): columnBase ≪ S, W ≪ m, v(gS) ≪ pencilWidth, 1/expJ(1000) tiny at topS, and expU(1024)
     below the horizon.
   - (RC/Igneous/Numbers, RC/Igneous/Giant.)
3. **§3 (T1).**
   - (a)–(b): the rack and its internal form. The row and column bijections hold; |Row|ₕ < Q_451 and
     |Col|ₕ < Q_501; the ten index types are testable.
   - (c): log master = J^8·primeLog, 1 ≺_(expJ(6)) master and 1 ≺_master expJ(8).
   - (d): the deck identities side(i)·cut(i) = d, and the internal bounds on stride, step, cut and
     side.
   - (e): radius, bins and length are positive; frameRadius ≤ Q_501; log tileCount ≤ m⁴;
     tileCount ≤ Cloud_700000000; Tile is testable.
   - (RC/Igneous/{Rack, Job, Deck}, RC/Frames/Size, RC/Freeze/Tile.)
4. **§4 (T1).**
   - The block action act(S, P, B) : Perm S → Perm P is a homomorphism with
     act(g)(place x) = place(onBlock(g)x). Its transfer hact keeps 1 and products.
   - hear = radioIn∘repeater∘encode∘feed is a homomorphism.
   - chop is additive, and advance(ρ + σ) = advance(ρ)∘advance(σ).
   - observe(cellShift(ρ)a) = hear(advance ρ)(observe a).
   - pack has register ρ and observation ω, and pack(register a, observe a) = a. A cell is
     determined by its register and its observation.
   - All of this also holds internally.
   - (RC/Igneous/Packet, ER/Oscillator/Radio, ER/XTR/AEP/Act.)
5. **§5 (T1).**
   - The laws of info = log|·|ₕ on products, map types, ℤ/n and G_n.
   - The twelve bounds of (b), up to info(Cell) ≺ Slack_687000000.
   - (c): info A ≤ Slack_i gives 1 ≤ |A|ₕ ≤ Cloud_i, and info A ≤ Slack_1 gives testability. The
     fourteen listed types are testable.
   - (RC/Ramp/Size.)
6. **§6 (T1), with G3.**
   - The panel identities over every ring.
   - Payloads over ℤ form a group, and mat is an injective homomorphism into GL(I ⊔ K, ℤ).
   - G3: the same over every ring R.
   - (RC/Marker/Panels.)
7. **§7 (T1), with G2.**
   - stir is functorial.
   - paintPacket and paintCell are homomorphisms.
   - The conjugation laws hold: paintPacket(s)∘advance(tug(s)ρ) = advance(ρ)∘paintPacket(s), and
     the cellShift and observe laws.
   - Painted permutations form a group, and so do moves, with the moveMat and moveCell laws.
   - The actor shift law holds. log|Actor(E)|ₕ ≺ Slack_680000000, and Actor(E) is testable.
   - G2: painted permutations ≅ `TauCeti.WreathProduct`.
   - (RC/Marker/{Packet, Move, Col}, RC/Archive/Actor.)
8. **§8, with G1.**
   - (a), T1: field(E) is internally totally complex and contains an internal square root of −1;
     log dg ≼ J^8.
   - (c)–(e) as filed: T1 given the two propositions of C5.
   - (f), (c′), (d′): T1, with no hypothesis. (e′): T1 given Calibrates.
   - (RC/Archive/Field; the two propositions are the fields unram_iff and rdLog_le of RC/Place/API.)
9. **§9 (T1).**
   - (a): the camp's menu is light at u, contains every standard prime and every element of ★𝔅,
     and its settings satisfy RSS-I §7(c).
   - (b): the high slot is Good at QS_10000000.
   - (d): the size bounds on Active, Facade, the copies, addrPow, Addr, extraCopies and Pack, and
     testability.
   - (RC/Archive/{Bands, Frequency, Pack}, RC/Leaf/Platform.)
10. **§10 (T1).**
    - (b): for a filing z, kitCost and rd are moderate at QS_200; params(z) are station parameters
      with the camp's settings and the fits.
    - (c): 1 ≤ |Spect|ₕ ≤ Cloud_680000000; Spect and the lanes are testable; |lanes|ₕ ≤
      Cloud_640000000.
    - (RC/Archive/Foundation: Filing, params, lanes_card.)
11. **§11 (T1).**
    - (b): every station with parameters q is the station of a dock on q.
    - (c): G = SlackS_600000000 is a pocket. For every archive a and every scale g < G, the views of
      the cold category of main(a) at g have box stock.
    - (RC/Archive/Record.)
12. **§12 (definitions).** Fluency is the rank of the product of restriction rays. A rolling family
    passes the sound scan as filed. ray is legal. (ER/Down/{Fluency, SoundScan}.)
13. **§13 (T1).** For a filing z with 10^12 ≤ K0, stage(z) is a soundstage (IRP-II §1(b)) and
    finish(stage z) = params(z). (ER/Down/Stage: stage, finish_stage.)
14. **§14 (definitions).**
    - (a): the history of a plain trial.
    - (b): the statement of the arrangement, as a proposition. There is a real k ≥ 10^12 such that
      for every filing z with K0 = ★k and every concert p (EGF §9(b)) there is a dock d on params(z)
      such that station(d) has an album for p (Part I §18) and the trial underlying station(d) has
      a history.
    - The quantifier order ∃k ∀z ∀p ∃d is part of the statement.
    - Part VIII §20 proves it from five hypotheses (prose here).
    - (ER/Desk/History: History; ER/Desk/Result: Arranges.)

`Suggested.lean` (design): this part has no headline. Its acceptance test states with `sorry`:
- a sample of the T1 laws: §4(c) observe∘cellShift and the pack law; §6(b) and G3; §7(c′) (G2);
  §8(f) (G1, a standard statement about number fields) and §8(c′) (standard, about the jobs of an
  environment);
- §13's finish equality, if the internal framework can be stated against the pinned libraries.

The hyperfinite framework of HLC is not in the pinned libraries. So the design decides which
internal objects `Suggested.lean` can state, as the designs of HLC and RSS decide for theirs.

## Suppliers

**On main:**
- **ExplicitNumberFields** §0.7 (Serre's bound, root-discriminant form): G1, §8(f). In the merge
  order at line 322.
- **ArithmeticDynamics** §5.36: a comparison only (C4).
- **Mathlib** and **Tau Ceti**: C12.

**In open pull requests:**
- **RankAndOrderOfVanishing** (#7620) §4.1: the effective prime count P(1/2), a field of a filing
  (§10). In the merge order at line 61. It does not cite this family.

**On the board (designs or targets; none of this family is yet in `merge-order/ORDER.txt`). All
must precede this roadmap:**
- **RestrictionToSynchronizedIntervals** (Part I, the Base, #42327): §§12, 15, 18. §17 is named in
  prose only.
- **HyperfiniteLengthCategories** (design #42849): §§4–8, 7(d), 8(c), 9–11.
- **HyperfiniteLengthCategoriesPartII** (design #42868): §§1–2, 2(c)–(e), 7, 12, 14(a)–(f).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§12(a)–(b), 15(c).
- **HyperfiniteLengthCategoriesPartVI** (design #42895): §13(e).
- **RestrictionSpacesOfStations** (design #42910): §§4 (kits, Calibrates), 5(a)–(b), 6(a),
  7(b)–(d).
- **RestrictionSpacesOfStationsPartII** (design #42933): §§1, 2(a), 4, 6–7, 13, 16(a), 18(c).
- **RestrictionSpacesOfStationsPartIII** (design #42932): §§2 (with 2(c′), G1), 7, 12(b),
  12(d)–(e), 13(a)–(b).
- **EllipticCurveEnvironments** (design #43078): §§1(b), 12, 13(a)–(d).
- **InterpolationAtRetainedPlacesPartII** (design #43079): §1(a)–(c).
- **ExtractionOfGaussianFlags** (design #43145): §9(b).

Each of these triages already lists this part, or for HyperfiniteLengthCategories I–III the family
as a whole, among its consumers (report).

**Named in the Scope only, as prose (C8):**
- VerticalFluxReductionPartII §3(b) and VerticalFluxReductionPartIII §18;
- ExtractionOfGaussianFlags §§9(e), 14(e);
- InterpolationAtRetainedPlacesPartIII §11(f) and InterpolationAtRetainedPlacesPartV §27;
- Part I §17 and Part VIII §§19–21;
- LocalDifferentsThroughEmbeddings §8(b).

The filing asks no supplier for an addition. The statements this part needs from suppliers are
all stated there; I read each one (report).

**Merge order:**
- after every supplier above, and after Part I;
- before Parts VII and VIII of this family, and before LocalDifferentsThroughEmbeddings (#42586),
  whose §8 cites §8 here.

## Consumers

These open targets cite this part. I read their issue texts (data). The ids they cite are in C1.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334). Its §20 proves Arranges (§14(b)). Along
  the way it uses:
  - the field's square root of −1 (§8(a));
  - filings and docks (§§10–11, 11(a));
  - the pocket of the camp (§11(c));
  - the sound scan (§12(b));
  - the stage (§13);
  - the comparison items 3–8 of §15.

  Its §19 proves that every rooted plate has a sound rolling family passing the sound scan.
- **RestrictionToSynchronizedIntervalsPartVII** (#42333). It uses ray and fluency (§12) and
  proves SoundScan for its rolling family.
- **LocalDifferentsThroughEmbeddings** (#42586). Its §8 states the class PlaceAPI and cites §8
  here for fields 2 and 8 (G1 makes field 8 a stated clause, §8(f)).
- **RestrictionToSynchronizedIntervals** I and III–VI (#42327, #42329–#42332): the Scope paragraph
  only (§14(b)).
- *Through Part VIII:* the end goals the filing names, ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness. They are named only.
  RankAndOrderOfVanishing (#7620) takes its joint statements as hypotheses and relies on no roadmap
  of this family.

**Not consumers:** InternalWeakCurves I–II (#42777, #42778) cite Part I §§7(a), 11–13 of this family,
not this part.

## Sources

- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  ℚ*, December 19, 2026 edition. The authors' repository openai/math (commit 25d68c0), file
  paper.pdf of the folder named in the filing. Licence class author-page (Apache-2.0); machine-written,
  not refereed; status certified.
  - Locators: §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86),
    Definitions 3.63 and 3.64 (p. 87), Theorem 3.65 (p. 88), Theorem 3.75 (p. 96), Theorem 3.80
    (p. 102), Theorem 3.82 (p. 107).
  - Used by §15 and the Scope. I checked the statements that §15 compares (report).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory, at commit 25d68c0.
  Licence class author-page (Apache-2.0); machine-written, unrefereed; status certified.
  - Keyed by RC/Archive/Foundation.lean. I read through the sources service the 33 files the filing
    restates and the 4 it only locates.
  - Every filed range lies inside its file and encloses the declarations of C2. None of the files
    contains `sorry`, `axiom` or `native_decide`.
- Both keys are recorded in `packages/RestrictionToSynchronizedIntervalsPartII/sources.toml`, with
  the same ids as in the other packages of this family. The sources check reports 0 problems.
- No other book or paper is needed. Serre's bound is cited through ExplicitNumberFields §0.7, the
  wreath product through Tau Ceti, and block matrices through Mathlib. No text is missing, and
  there is no `needs-references.toml`.

## Risks

- **The framework is far above the libraries.** Every internal object here rests on
  HyperfiniteLengthCategories I–III and VI, RestrictionSpacesOfStations I–III and
  EllipticCurveEnvironments, all still designs on the board. The design cannot be accepted before
  them. It cites them by their README ids, which may differ from the filed numbers used here
  (C1 of each of their triages keeps the filed numbers readable).
- **Base not yet triaged.** Part I (#42327) is claimed and has no triage file. If its design
  renumbers §§12, 15 or 18, the citations here follow it.
- **Non-vacuity of the arrangement.** Arranges quantifies over filings. A filing needs:
  - a staff, which exists given Calibrates (§8(e′)), and no roadmap proves Calibrates (C6);
  - P(1/2), given by RankAndOrderOfVanishing §4.1(c) through
    GeneralizedRiemannHypothesisFromWindowBounds §5.2.

  The statement is as filed and correct either way, but if no filing exists it says nothing. A Check
  should record this, and the operator may want a target for Calibrates (as the
  RestrictionSpacesOfStations triage already suggests).
- **G1 depends on two neighbours.**
  - The inertia criterion is RestrictionSpacesOfStationsPartIII 2(c′). That clause is a triage
    item, not yet a README id.
  - ExplicitNumberFields §0.7 states the bound for relative discriminants. The base-ℚ reading is a
    one-line specialisation, but the design must check that R_K there is the library's rdLog
    (log|disc K|/[K:ℚ]; RC/Analytic/Hartley).
  - If either fails, (c)–(e) keep their hypotheses as filed (C5) and nothing else changes.
- **Naming.** The filing reuses T, U, copies, K, S, d and "packet" within one part (C10). A design
  that keeps the library's names without the C10 table will be ambiguous in its routes.
- **Sources.** Both are open (author-page, Apache-2.0), machine-written and unrefereed. Nothing is
  missing.
