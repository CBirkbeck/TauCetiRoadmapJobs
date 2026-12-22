Verdict: design
Name: RestrictionToSynchronizedIntervals
Base: none
Owner: none

# Restriction to synchronized intervals, Part I: legality on large index types and isomorphisms of arena objects; losses and proximal points; flags on a grain in compact categories; stations; portals, renders, asks and outcomes; the rendering contract and albums

Filed as board issue #42327. The filed text (`packages/RestrictionToSynchronizedIntervals/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general target G1 below. The report
(`reports/TARGET-RestrictionToSynchronizedIntervals.md`) records the searches, the checks of the
filed mathematics against the formal library and the manuscript, and the consumer census.

## Scope

This is a new roadmap. It is Part I of an eight-part family. Parts II–VIII are their own board
targets (available, no triage file yet) and become Part II–VIII roadmaps on this base:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #42327 | losses and proximal points, minting, stations, portals and renders, the rendering contract, albums |
| II | RestrictionToSynchronizedIntervalsPartII | #42328 | named sizes, packets, the station field, filings, docks and archives, the sound scan, the statement of the arrangement (§14(b)) |
| III | RestrictionToSynchronizedIntervalsPartIII | #42329 | rank sums of pencils, vanishing of readings, stability of a cut, the exact length of full cuts |
| IV | RestrictionToSynchronizedIntervalsPartIV | #42330 | hearing of slot evaluations, branch stability, slot meshes, the guard theorem, radix synchronization, the probe law |
| V | RestrictionToSynchronizedIntervalsPartV | #42331 | subquotients presented by traces and frames, bindings of a synchronized cut |
| VI | RestrictionToSynchronizedIntervalsPartVI | #42332 | slot bindings, vertical and local actions, suffix saturation, spreads, joints, lens bindings |
| VII | RestrictionToSynchronizedIntervalsPartVII | #42333 | the rebased trial, its pages and totality, good cuts, the gain law, mesh sales, the upgrade |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | #42334 | transfer along a chute, the station built from an answer, the proofs of the headlines (§§19–21) |

The family has three headlines, all in Parts II and VIII: soundness of the rolling (Part VIII
§19); the arrangement, stated in Part II §14(b) and proved in Part VIII §20 from five hypotheses;
and the closing statement composing the family's stages (Part VIII §21). This part proves none of
them. It owns the vocabulary they are stated in and one of their hypotheses, the rendering contract
(§17), which it states completely and does not prove (C6).

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states any object of this part (report, "Searches"). This is the family's Part I and
goes first, so it is a design, not a Part II. There is no merge:

- Parts II–VIII cite this part by its filed ids (Consumers). None of them restates its objects.
- The HyperfiniteLengthCategories (HLC) I–VI, ExtractionOfGaussianFlags (EGF) I,
  RestrictionSpacesOfStations (RSS) I–III and GlobalAndLocalRegisters (GLR) I designs are its
  suppliers. Their triages list this part as a consumer of exactly the ids it cites, and leave its
  files to it. HLC III names `RC/HX/{RollPi, BarProduct, Compact}` as this part's. EGF I names
  `RC/Flags/Extract.lean` (mass floors) as this part's. RSS II owns onDouble (its §19(b)); this
  part only locates it.
- InternalWeakCurves I–II (#42777, #42778) cite §§7(a), 11–13 here: consumers. IWC II's
  "portals" are spans inside one category, a homonym (C5).
- VerticalFluxReductionPartII (#42192) asks GraphConnectivityAndFlows §4.1 for an addition on
  ε-maximisers of w − θ·μ. A2 below is a different, exact, parametrised statement for the same
  section. Its first clause is the error-free case of that addition. The two neighbour each other
  and do not overlap (C8).
- SimultaneousNearMinimizers, MetricPoincareInequalities, InterpolationAtRetainedPlaces I–V and
  ObstructionToMixing I–III share words or suppliers only (club, album, pocket, averaging in
  nonpositive curvature). They state other objects.

**What this part owns.** Six layers, in the filed order, which the dependencies force (§12(c)
needs §§6(a), 7(a), 10(c); §10(c) needs §§6, 9; §6 needs §§1–5; §§15–17 need §§12–14):

1. Legality on large index types and isomorphisms of arena objects (§§1–2): clubs, guards,
   penalty and point clubs, guarded spaces; common boxes over any internal type; embeddings and
   isomorphisms of arena objects.
2. Losses and proximal points (§§3–6): three-point weights; losses; tariffs, best points and
   stable updates; box stock and the proximal point of a loss.
3. Flags on a grain in compact categories (§§7–10): repairs, cut bounds from a mass floor,
   minted tuples and flags on a grain, box stock of views below G.
4. Stations (§§11–12): rolls on hyperfinite products and free bars; pocket scales, solvent
   chassis, anchorages, stations.
5. The rendering vocabulary (§§13–16): tunes, films and portals between length categories at two
   scales; products, sub- and quotient portals; scopes, kit parts, gentle portals and renders;
   asks and outcomes.
6. The contract and albums (§§17–18).

**Boundaries.** These are imported by name and section, never restated (ids per C1 of each
supplier's brief):

- HLC I–VI: the universe, legality, scales, R_G, length categories, flags, rich families, token
  mints, full stock, arenas, views (Suppliers lists the sections).
- EGF I §§6, 9(b), 10: temperatures, lanes, concerts, books, cells, masses, picks, rounding, meshes.
- RSS I §§7–9, RSS II §§1, 4, 7, 13, 16, 19(b), RSS III §§7, 9–11: station parameters, rolling
  actions, free bars, motors, chassis, sheets, printings, plates, MM, PricePage, Pages, trials,
  factories, onDouble, grid actions, quote sheets, restrict, GoodCut, Total, Bounded, MeshSale.
- GLR I §12(d), (f): compilers and compiler pairings.

**Not in this part** (as filed): the proof of the rendering contract (C6, Risks R1); any step of
Parts II–VIII; the M1 constructions it is compared with (presented objects, the degree envelope).

### Conventions (binding on the design)

- **C1. Section ids.** Parts II–VIII and IWC I–II cite this part by the filed numbers §1–§18 and
  the filed clause letters (Consumers). The design keeps them.
  - Recommended scheme: the minor id is the filed number. Layer 1 gives 1.1–1.2, Layer 2 gives
    2.3–2.6, Layer 3 gives 3.7–3.10, Layer 4 gives 4.11–4.12, Layer 5 gives 5.13–5.16 and Layer 6
    gives 6.17–6.18.
  - If a check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.4, 3.1–3.4, 4.1–4.2, 5.1–5.4
    and 6.1–6.2.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. This is the
    arrangement of the family's other triages (GLR I C1, HLC III C1, RSS C1).
  - Cite suppliers by the ids their designs adopt, through their Conventions tables. Recheck them
    when a supplier design renumbers.
- **C2. Locators.**
  - M1 (`OAI26BSD`) is cited by printed number and printed page. The filed "l." and "TEX" line
    numbers never appear in the README. The pages, checked in the PDF's own running heads, are in
    Sources.
  - The formal library (`OAI26lib`, commit 25d68c0) is cited by file path and declaration name.
    The filed `file:line` ranges are correct (report) but are not README locators.
  - The library's guarded space of §1(d) is the declaration `gates` (`RC/Rich/Gates.lean`).
- **C3. One name per notion.**
  - §7(a)'s "compact" is HLC V §14(c)'s full stock under a second name. The library's `Compact`
    has exactly the one field `toFullStock`. The design says "C has full stock" and records
    "compact" as the library's word. It defines no second class.
  - §6(a)'s "box compactness" is box stock (`BoxCompact` extends `BoxStock`). Use one name.
  - §9(a) is a criterion for HLC V §13(a)'s token mint. It is stated as an "iff", with HLC V
    owning the definition, and is not a second definition.
- **C4. Imported objects.** Render (§15(c)) names motors, plain liners and printings (RSS II §§4, 7),
  onDouble (RSS II §19(b)) and the printed operations of RSS II §7. Ask (§16(a)) names Oracle's low
  and thin (HLC V §1(c), the oracle's precision) and compiler pairings (GLR I §12(f)). All of these
  are cited, not restated.
- **C5. Homonyms** (each meaning is fixed in Notation):
  - club (§1) is not the plates club(p) of InterpolationAtRetainedPlacesPartIV §23(b);
  - portal (§13) is not IWC II §1's portal, a span in one category;
  - album (§18) is not the album of InterpolationAtRetainedPlacesPartIII;
  - pocket scale (§12(a)) is not the pockets of IARP III;
  - tune (§13(a)) is not Part IV's tuned plus slots and `tune` (D/Bench);
  - render (§15(c)) is not GLR I's or GLR IV's render, nor RSS VI's;
  - a station (§12(c)) is not RSS I §7's station parameters;
  - Span_t (§13(a)) is not HLC IV §4(a)'s span (used in §7(b));
  - rate (a tariff, §5(a)) is not rate(z) (RSS II §4);
  - cut(p, x, y) (a printed operation, §15(c)) is not the cuts X_t of a flag or a good cut;
  - the mass floor d (§8) is not the distance d (§§2, 5); write it δ;
  - Pin's points a, b, c (§3) are not the scalars a ∈ R_g;
  - weights w (§3) are not the lane wire w (§§16, 18).
- **C6. The rendering contract.**
  - §17 is a definition: a proposition about all non-plain plates, scopes and asks. It is not an
    axiom, a `sorry`'d term or a hypothesis of any statement of this part.
  - Its term (`luxury`, `ER/Desk/Premium.lean`, through `Low.solve` in `ER/Low/Final.lean`) is
    located, with no route, as filed.
  - Consumers take it as a hypothesis: Part II §14(b) and Part VIII §§20–21.
  - The filed explanation of the conclusion stays: the clause is "solvent when PricePage holds",
    because the factory's scale is the pocket scale L.
- **C7. Statuses as filed.** Statuses are T1, except:
  - §9(b) is T2;
  - §12 is definitions with (c) T1; §13 is definitions with (a), (b), (d) T1; §15 is
    definitions; §16 is definitions with (d) T1;
  - §17 is a statement only;
  - §18 is a definition.
  The design keeps every filed Manuscript comparison (C2) and the Classification lines, including
  §2's comparison with Mazur–Ulam and §5's with CATZeroSpaces and FirstOrderOptimization.
- **C8. Additions.** The filing asks two roadmaps on main for one addition each, A1 and A2 (Suppliers).
  - The design writes each as an addition package to that roadmap, through the board's additions
    mechanism. Then §5(b)'s (gap) and (contraction) are A1's instances, and (order) is A2's.
  - The Lean's own tariff-relation routes stay, named in the Source line.
  - A1 depends on HLC VI's addition to CATZeroSpaces §1.3 (its clause (ii), Reshetnyak's
    inequality for K-valued pseudometrics). A1 goes in after it.
  - Fallback: if an addition is not accepted, the filed routes stand, and the addition is named in a
    Classification line only.
  - A2 and VFR II's ε-maximiser addition go into the same section. Give them distinct ids, and
    let each name the other in its Classification line.
- **C9. The acceptance test** (Risks R3). `Suggested.lean` states G1 for pair-law cones. If the
  design includes the small-t lemma of §5 (`le_by_small`), it is a one-line corollary of Mathlib
  `le_of_forall_pos_le_add`, and it is cited rather than proved.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (C7). The
locator `filed §k(x)` is the section and clause of the filed text. Library locators are files and
declarations of OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory` (RC = RankCircuits,
ER = EllipticRank). Every filed Source line was matched to its declarations (report). The
statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | clubs, map, the space of a club, the kernel criterion; preservation, guard, the penalty club; a common box for legal families over any internal type, richness and two-way laws of the arena operations, the point club; guarded spaces | T1 | `RC/Rich/Club.lean` (`Club`, `map`, `space`, `viaKernel`, `Preserves`, `guard`, `penaltyClub`), `RC/Rich/Plots.lean` (`bounded_large`, `rich_shift`, `rich_clip`, `rich_seg`, `twoway_*`, `ptClub`), `RC/Rich/Gates.lean` (`gates`) |
| T2 | §2(a)–(c) | the segment characterisation, the two Pythagoras identities, the chain inequality; embeddings and what they preserve; isomorphisms, their law, the automorphism group | T1 | `RC/Flags/Iso.lean` (`eq_seg`, `d_sq_join`, `d_sq_meet`, `d_sq_chain`, `Embeds` with its lemmas, `Iso`, `Aut`, `space`, `refl`, `symm`, `trans`, the group instance) |
| T3 | §3(a)–(b) | three-point weights; avg and E with their laws; two(t), unary | T1 | `RC/Dynamo/Weights.lean` (`Pin`, `Distribution`, `Weights`, `avg`, `E`, `res_spec`, `E_approx`, `res_avg`, `two`, `E_two`, `unary`); the summation-tactic instances are not targets |
| T4 | §4(a)–(c) | convex functions, losses and their law; constants, clipping, shifted submodularity; zero, sums, scaling, finite sums, pullback along isomorphisms, owe(i, a) | T1 | `RC/Flags/Loss.lean` (`Convex`, `Loss`, `space`, `const`, `clip`, `sort_shifted`, `pull`, `owe`, the monoid instances, `sum_apply`) |
| T5 | §5 opening, (a)–(c) | fid and its CAT(0) inequality; tariffs; best points: gap, uniqueness, trace, contraction, order, shift, zero; stable updates and their laws | T1 | `RC/Flags/Tariff.lean` (`fid`, `fid_seg`, `le_by_small`, `Tariff`, `Loss.tariff`, `Best`, `gap`, `unique`, `tr`, `d`, `mono`, `shift`, `best_zero`, `Stable`, `of_best`, `Stable.shift`, `const`, `box`, `owe`, `tail`, `d₁`, `norm`) |
| T6 | §6(a)–(c) | box stock; detectability, common boxes, two-way averages, fid under clipping; the proximal point: existence over box stock, uniqueness, stable update, gap, legality, constants, equivariance, the zero loss at two points | T1 | `RC/Rich/Box.lean` (`BoxStock`, `minted_box`, `minted_box_petit`, `stocked_box`), `RC/Flags/Prox.lean` (`BoxCompact`, `detectable_pt`, `Pt.bounded_pin`, `twoway_E`, `twoway_fid`, `fid_clip`, `exists_prox`, `prox`, `stable`, `gap`, `prox_eq`, `legal_prox`, `prox_const`, `prox_zero`, `map_prox`, `commute`, `zero_two`) |
| T7 | §7(a)–(b) | full stock ("compact", C3) and detectability of subobjects; arrays, repair, slotRepair | T1 | `RC/HX/Compact.lean` (`Compact`, `detectable_sub`), `RC/Flags/GridCompact.lean` (`Arrays`, `repair`, `legal_repair`, `repair_on`, `On.repair`), `RC/Rich/Stock.lean` (`slotRepair`) |
| T8 | §8(a)–(c) | mass floors; cut bounds by cross, over, leak and lift | T1 | `RC/Flags/Extract.lean` (`MassFloor`, `HasMesh.massFloor`, `On.mass_le_cross`, `On.mass_le_over`, `On.mass_le_leak`, `On.mass_le_lift`, `cut_le_over`, `cut_le_leak`) |
| T9 | §9(a)–(c) | the token-mint criterion (C3); minted tuples; rich repairs, steps and roundings; minted flags on a grain; minimisers of penalty-like families on flags | (a), (c) T1; (b) T2 | `RC/Rich/TupleMint.lean` (`Minted.maker`, `Minted.tuples`), `RC/Rich/Stock.lean` (`rich_repair`, `minted_on`, `minted_on_petit`, `stocked_on`, `min_on_stock`), `RC/Rich/Round.lean` (`rich_steps`, `rich_round`) |
| T10 | §10(a)–(c) | projections of rounded flags; boxed points as projections of flags on a symmetric grain; box stock of the views of C at every g < G | T1 | `RC/Flags/ViewCompact.lean` (`project_round`, `exists_project_on`, `view_stock`) |
| T11 | §11(a)–(b) | rolls commute with eval, products, hyperfinite sums, joins and meets, Im_t, Ker_t; binary products; free bars on products | T1 | `RC/HX/RollPi.lean` (`eval_roll`, `pi_roll`, `sum_roll`, `roll_join`, `back_meet`, `roll_pi`, `back_pi`, `rollIm_pi`, `rollKer_pi`), `RC/HX/BarProduct.lean` (`roll_prod`, `Free.prod`, `rollIm_prod`, `Sub.free_pi`, `free_pi`) |
| T12 | §12(a)–(c) | pocket scales; solvent chassis; anchorages and stations; what a station gives | definitions; (c) T1 | `RC/NSA/Pocket.lean` (`Pocket`), `RC/Rectangle/Solvent.lean` (`Chassis.Solvent`), `RC/Rectangle/Port.lean` (`Anchorage`, `Station`, `Station.pocket`, `Station.compact`, `Station.box`, `Station.warm`, `penalty_height`, `rich_red₂`) |
| T13 | §13(a)–(d) | tunes, obs, Span, Fix; film, cell, shot; portals, matching, mapping; their laws | definitions; (a), (b), (d) T1 | `ER/Low/Tune.lean` (`Tune`, `obs`, `Span`, `Fix`, `Span.add`, `Span.sub`), `ER/Low/Portal.lean` (`film`, `cell`, `shot`, `Portal`, `Matches`, `Maps` and their lemmas), `ER/Low/Frames.lean` (`shot_mono`, `shot_epi`) |
| T14 | §14(a)–(c) | product portals, pairings, graphs; transfer of injectivity and surjectivity, cancellation; portals along injective and surjective maps; sub- and quotient portals and induced maps | T1 | `ER/Low/Twin.lean` (`prod`, `Maps.pair`, `Maps.copair`, `Maps.prod`, `Matches.prod`, `Matches.sup`, `Maps.graph`, `Matches.is_graph`, `Matches.maps`), `ER/Low/Frames.lean` (`Maps.mono`, `Maps.epi`, `Maps.bij`, `Maps.cancel_mono`, `Maps.cancel_epi`, `exists_left`, `exists_right`, `Matches.obj`, `Matches.quo`, `Maps.subMap`, `Maps.quoMap`) |
| T15 | §15(a)–(c) | scopes and drop(L); kit parts and out(b); gentle portals; renders | definitions | `ER/Low/Render.lean` (`Scope`, `Scope.drop`, `KitParts`, `KitParts.out`, `Portal.Gentle`, `Render`); located: `ER/Rebase/Raw.lean` (`onDouble`, RSS II §19(b)) |
| T16 | §16(a)–(d) | asks; outcomes; the trial and the factory of an outcome; mesh sales pass to the outcome at L = SlackS_600000000 | definitions; (d) T1 | `ER/Low/Result.lean` (`Ask`, `Outcome`, `Outcome.trial`, `Outcome.factory`, `Outcome.meshSale`) |
| T17 | §17 | the rendering contract (C6) | statement; proved outside this roadmap | `ER/Desk/Luxury.lean` (`Luxury`); located: `ER/Desk/Premium.lean` (`luxury`) |
| T18 | §18 | albums of a station for a concert | definition | `ER/Desk/Album.lean` (`Album`) |

### General statements beside the filed ones (principle 3)

- **G1. Layer 2's geometry for every pair-law cone and every finite family of weights.** HLC VI's
  triage (its G2) has its design state the arena geometry for every *pair-law cone over K*. Here K
  is a linearly ordered field with a map √ such that √x ≥ 0 and (√x)² = max(x, 0). An object of an
  arena at g is the instance K = R_g. The following filed clauses use only that geometry and field
  arithmetic, with no legality:
  - §2(a);
  - §2(b), for maps between two pair-law cones over the same K;
  - §4(b), for any f : P → K that is invariant under shift and submodular, with f ≥ 0 and
    f(0) = 0;
  - §5 opening and (a)–(c);
  - the two-point clause of §6(c): seg(X_a, X_b, τ) is the best point of the zero tariff for
    the weights (1 − τ, τ). This is an existence-free characterisation.

  The design states them as final targets for every pair-law cone P over K, with weights any family
  w : ι → K over a finite type ι, w ≥ 0, Σw = 1, and E_w(f) = Σ_i w_i·f(i).
  - The filed forms follow by instantiation: K = R_g, ι = Pin, w_p = res(w.p) (§3(a) gives
    res(w.p) ≥ 0 with sum 1).
  - The routes are the filed ones, with E_w in place of E. Status T1. The legality clauses (fid
    legal, §2(c), §4(a), (c), §6(a)–(b)) stay with the arena.
  - If HLC VI's design does not adopt pair-law cones, G1 lapses, and the filed arena forms stand
    alone. Nothing else changes.
  - The consumers cite only the filed ids, so their citations stay valid.

No other filed statement is a special case of a more general one that the sources support:

- §6(c)'s existence needs box stock, the collection's compactness. No form over a general ordered
  field exists, since a non-archimedean K has no completeness. The real counterpart is cited
  (CATZeroSpaces §3.2, existence in complete spaces).
- §3 keeps three internal inputs in the arena. G1 covers any finite family of inputs. M1's
  "internal probability law on a list of inputs" stays a comparison.
- §§1, 7–18 are stated for every arena, length category, grain, view, station, plates, scope and
  ask of the framework.

## Suppliers

All are on the board and must precede this roadmap in the merge order. None of them is in
`merge-order/ORDER.txt` yet.

- **HyperfiniteLengthCategories** (design #42849): §§4–5 (internal types, transfer), §8 (testable
  types, probes, the probes' level), §9 (spaces, laws, plots, legality), §13(a)–(b) (extension of
  sequences; [horizonN] testable).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1 (≼, ≺, ≤ₐ, =ₐ), §2(a)–(b) (scales,
  v(G), the horizon), §6 (R_G, val, res), §14(d) (Slack_i, SlackS_i).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§1, 4, 8(a), 9(a), 9(c), 10(a)–(b),
  11(b), 12–13, 14(a)–(b), 15–17.
- **HyperfiniteLengthCategoriesPartIV** (design #42876): §§1, 2(a), 4(a), 5(c), 5(e), 6(a), 7, 12.
- **HyperfiniteLengthCategoriesPartV** (design #42890): §1(c) (low, thin), §§5, 7(a), 8(b),
  11(a), 11(c), 12(a)–(b), 13(a)–(c), 14(c), 16.
- **HyperfiniteLengthCategoriesPartVI** (design #42895): §§1, 2(a)–(b), 3(a), 3(c), 3(d), 5(a),
  5(c)–(e), 6(a), 6(b), 6(d), 6(e), 7(a), 9(a)–(c). Also its G2 (pair-law cones, for G1 here) and
  its addition to CATZeroSpaces §1.3 (for A1).
- **ExtractionOfGaussianFlags** (design #43145): §6 (temperatures, lanes), §9(b) (concerts,
  books), §10(a)–(d) (cells, masses, picks, round, fine grains, meshes).
- **RestrictionSpacesOfStations** (design #42910): §7 (station parameters), §8(b), (c), (e)
  (rolling actions), §9 (free bars and the classical half).
- **RestrictionSpacesOfStationsPartII** (design #42933): §1 (wide), §4(a)–(b) (motors, chassis,
  sheets, plain), §7 (printings, plates), §13 (MM, PricePage), §16(a) (Pages, trials, factories),
  §19(b) (onDouble).
- **RestrictionSpacesOfStationsPartIII** (design #42932): §7(a), (c) (grid matrices, grid actions),
  §9(b), (d) (bought at c, quote sheets), §10 (restrict), §11(a)–(d) (GoodCut, Total, Bounded,
  limit, MeshSale).
- **GlobalAndLocalRegisters** (design #42955): §12(d), (f) (the cold compiler's A, compiler
  pairings).

Roadmaps on main:

- **CATZeroSpaces** §§3.2, 3.4: comparisons in §§5–6, and the home of A1.
- **GraphConnectivityAndFlows** §4.1: comparison in §5, and the home of A2.
- **FirstOrderOptimization** §3.2: proximal maps on Hilbert spaces, a comparison.

Libraries:

- Mathlib `le_of_forall_pos_le_add`: the small-t lemma of §5, `le_by_small`, follows at once (C9).
- Mathlib `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`: Mazur–Ulam, §2(b)'s comparison.
- Tau Ceti `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and
  `TauCeti.IsSubmodular.isSublattice_minimizers`: §4's submodularity and A2's one-function cases.
- Tau Ceti `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and
  `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`: A1's real one-input case.

**Additions to suppliers.** Each was searched for by mathematical object (report, "Searches").
Neither is stated in the generality asked for, so each whole statement is the addition.

1. **A1, to CATZeroSpaces §3.4, "Penalised barycentres, values in an ordered field".** As filed
   (§5, Classification).
   - Setting: K is an ordered field and d a K-valued pseudometric on X. Points p_t(x, y) satisfy
     the hypothesis of (ii) of HLC VI's addition to §1.3. L is convex along p_t. Weights w_i ≥ 0,
     W = Σw_i, and G_x = L + ½Σw_i d(·, x_i)².
   - (i) The gap inequality, and uniqueness up to distance 0 when W > 0.
   - (ii) W·d(b, b′) ≤ Σw_i d(x_i, x′_i).
   - Stated elsewhere only in other generality:
     - CATZeroSpaces §3.2 `IsMinOn.add_mul_dist_sq_le`: real values, midpoint strongly convex G;
     - CATZeroSpaces §3.4 `sum_mul_dist_le_of_isMinOn`: real CAT(0), L = 0;
     - Tau Ceti's `PenalizedConvex` resolvent lemmas: real values, one input;
     - FirstOrderOptimization §3.2: Hilbert spaces.

   The filed route was checked (report).
2. **A2, to GraphConnectivityAndFlows §4.1, "Monotone minimisers".** As filed.
   - Setting: L is a lattice, Θ a preordered set, K an ordered cancellative commutative monoid,
     and f : L × Θ → K satisfies f(a ⊓ b, θ) + f(a ⊔ b, θ′) ≤ f(a, θ) + f(b, θ′) for θ ≤ θ′.
   - Then minimisers move up: a ⊓ b and a ⊔ b are minimisers, and a ≤ b when a is the only
     minimiser at θ.
   - Stated elsewhere only for one function: Tau Ceti `IsSubmodular.isMinOn_sup_inf` (two
     constraint sets) and `isSublattice_minimizers` (one-point Θ, as filed).
   - VFR II's addition to the same section keeps errors and a modular–supermodular form (C8).
   - The classical name is Topkis's monotonicity theorem. The route is complete and elementary,
     so no source is needed.

## Consumers

Filed targets that cite this part by section (C1), with the ids each cites:

| Target | Ids cited |
| --- | --- |
| RestrictionToSynchronizedIntervalsPartII (#42328) | §§12, 15, 17, 18 |
| RestrictionToSynchronizedIntervalsPartIII (#42329) | §§12(a), 17 |
| RestrictionToSynchronizedIntervalsPartIV (#42330) | §§12, 12(a), 17 |
| RestrictionToSynchronizedIntervalsPartV (#42331) | §17 (Scope) |
| RestrictionToSynchronizedIntervalsPartVI (#42332) | §§11, 11(b), 17 |
| RestrictionToSynchronizedIntervalsPartVII (#42333) | §17 (Scope) |
| RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§12(a), 12(c), 13(c)–(d), 15(a), 15(c), 16(a), 16(b), 16(d), 17, 18 |
| InternalWeakCurves (#42777) | §7(a) |
| InternalWeakCurvesPartII (#42778) | §§7(a), 11, 11(a), 11(b), 12, 12(b), 12(c); §13 named as a homonym |

None of them asks this part for an addition. Every id they cite exists in the filed text
(checked). §§1–6 and 8–10 have no filed citer outside this part (Risks R2). Through Parts II and
VIII, the family's end goals are the collection's statements on zeros and ranks
(ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, open pull requests) and on Ш
(TateShafarevichFiniteness, on main), as the filed "Why it matters" names them.

## Sources

Both works are in `packages/RestrictionToSynchronizedIntervals/sources.toml`, fetched through the
sources service from the authors' repository (licence class author-page, Apache-2.0) and
certified. No text is missing, and `needs-references.toml` is not needed.

- **OAI26BSD = M1**, OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q", OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf` at commit 25d68c0.
  Machine-written, not refereed. It is used for comparisons only. Printed pages equal page
  positions (running heads checked). The pages for C2:
  - Definitions 3.58 "Word loss" and 3.59 "Proximal minimization", pp. 74–75 (§§4–6);
  - §3.6.2.5 "Constructing the proximal minimizer by iteration", p. 81 (§6);
  - Definitions 3.63 "Ray certificate on a lane" and 3.64 "Matching on a register", p. 87 (§18);
  - Definition 3.69 "Rewards", p. 91, and Definition 3.71 "Score condition Q", p. 92 (§12);
  - §3.7.3.2 "Construction of rewards by simultaneous selection", p. 94 (§17(4));
  - Definition 3.74 "Roots and constant relations", p. 95 (§15);
  - Theorem 3.75 "Optimization along increasing paths", p. 96 (§17);
  - Definition 3.76 "Path tokens", p. 97 (§15);
  - Definitions 3.77 "Token relations" and 3.78 "Presented objects and arrows", p. 98 (§15);
  - Definition 3.79 "Degree envelope", p. 100 (§17).

  Every filed title matches the text.
- **OAI26lib**, the formal library in the same repository (`lean/OAI/NumberTheory`, commit
  25d68c0). Machine-written, not refereed, and consulted as text; nothing was built. The key file
  is `ER/Desk/Luxury.lean`. All 30 other files that the filing restates or locates were read at the
  same commit, and their declarations were matched to the Source lines (report).
- No book or paper beyond these is needed. The routes and the two additions are written in full
  in the filing.

## Risks

- **R1. The contract's proof is owned by no roadmap.**
  - The term `luxury` is proved by `Low.solve` in `ER/Low/Final.lean`. That proof imports a chain
    in `ER/Low` (Curtain, Cast, Performance, Print, Transfer, …).
  - No board target, open pull request or roadmap restates that chain. Only Tune, Portal, Frames,
    Twin, Render and Result (here) and Compiler (GLR I §12) are planned.
  - The family's headlines are therefore conditional on §17, as filed. This part is unaffected.
  - The design states §17 exactly (C6), so that a later roadmap can prove it against these ids.
- **R2. Sections with no outside citer.**
  - §§3–5 and 6(b)–(c) (losses, tariffs, the proximal point) and §8 (mass floors) are used by no
    filed section of Parts II–VIII. §§1, 6(a), 9 and 10 are used here only for §12(c).
  - They are the Lean form of M1 Definition 3.59 and the library's minimisation layer, likely
    used by the unowned proof chain of R1. The filing scopes them in, and they are kept.
  - The design states each in its own subsection, named by its mathematics, and does not
    present them as inputs of §§11–18.
- **R3. The acceptance test.** Arenas, R_g, legality, flags, length categories, plates and
  stations are definitions of HLC I–VI and RSS I–III, and are in neither pinned library.
  - At the pins, `Suggested.lean` can state G1. It needs a structure for pair-law cones over a
    linearly ordered field with a hypothesised √ (no choice, no sorry'd data, as HLC VI's test
    has it), and the clauses of §§2(a)–(b), 4(b) and 5 for it.
  - Everything else is recorded as not statable until the suppliers exist, as the sibling parts
    record theirs. No `set_option`.
  - A1 and A2 belong to their host roadmaps' tests, not this one.
- **R4. Supplier designs are unwritten.**
  - Every supplier is a design or target with no README yet, so their ids may change. The
    Conventions table absorbs renumbering (C1).
  - G1 depends on HLC VI adopting pair-law cones, and A1 on HLC VI's CATZeroSpaces addition. Each
    has a fallback (G1, C8).
- **R5. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library.
  - Triage checked by hand the routes of §§2(a), 2(b) (the right-inverse clause), 4(b), 5 (the
    lemma, gap, trace, contraction, order, the shift clause of (c)), 6(c) (the zero loss), 16(d)
    and both additions. It found no error (report, "Checks").
  - Every filed Source locator matches its declaration, and the contract's statement matches
    `Luxury` clause by clause.
