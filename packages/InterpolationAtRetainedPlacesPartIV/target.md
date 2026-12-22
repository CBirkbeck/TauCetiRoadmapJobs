Verdict: part-ii
Name: InterpolationAtRetainedPlacesPartIV
Base: InterpolationAtRetainedPlaces
Owner: none

# Interpolation at retained places, Part IV: bounded lines on a panel; the sections of a run; steps, benches and reflection; colours and detection; cold slot maps and the cold printing

This target was filed as board issue #41811. The filed text (`packages/InterpolationAtRetainedPlacesPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C10 and the general statements G1–G3 below. The report
(`reports/TARGET-InterpolationAtRetainedPlacesPartIV.md`) records the searches and the checks.

The most important items:
- **C1.** InterpolationAtRetainedPlacesPartV cites this part by its filed numbers (§§3(c), 6(d), 11,
  13, 15, 15(c), 16(c), 16(d), 16(g), 17(a), 17(d), 19, 26, 26(1)). The numbers stay readable.
- **C5.** Some filed sections define again what a supplier already defines (logUnit, base and slide
  are InterpolationAtRetainedPlacesPartII §9's; slide = track(natMat m) and strut(table A) = track A
  are InterpolationAtRetainedPlacesPartIII §1(c)'s). The design cites them instead. Two route
  citations are moved to their real homes.
- **G1, G2.** PrismAPI and WAPI are propositions that PressureLawsAndTaggedPacketsPartIII proves
  (§8 and §9(d)), and NilSale holds for every run with OffBook (InterpolationAtRetainedPlacesPartII
  §32). So the two headlines hold for every run with OffBook, and every such run has a coloured
  printing. These are final targets beside the filed ones.
- **G3.** §9 is the disjoint case of the second isomorphism theorem in a length category. The general
  theorem is a final target, preferably as a planned addition to HyperfiniteLengthCategoriesPartIII.

## Scope

**The family.** InterpolationAtRetainedPlaces has five parts. This target is Part IV.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | InterpolationAtRetainedPlaces | #41808 (triaged: design) | tagged marks, packets and discounts |
| II | InterpolationAtRetainedPlacesPartII | #41809 (claimed, no triage yet) | stage data, premises, menus and supply; OffBook, NilSale, adverts and keys |
| III | InterpolationAtRetainedPlacesPartIII | #41810 (claimed, no triage yet) | racks, showpieces, the hall, mortality and cables; the contracts Starry, Span, Colored, Guard (§§24–25) |
| IV | InterpolationAtRetainedPlacesPartIV | #41811 (this) | sections and cold slots: proves Span (§11) and Guard (§26) for every run |
| V | InterpolationAtRetainedPlacesPartV | #41812 (available) | the hot realisation and the performance (headline, §27(c)) |

The family restates the collection's Lean proof of the Lean form of M2 Theorem 15.1 "Interpolation at
all retained places" (p. 399). This part proves the two contracts that Part III states for a run and
that the hall of Part V's performance takes as fields:
- **the sections theorem** (§11, library Sections/Sections.lean, theorem span): for a run z with
  PrismAPI and OffBook, the strip package Bound holds for the run's sheets, and Span(z) of Part III
  §24(c) holds (z is Starry, the run's motor is a scope law whose grid action has Canopy at rolls,
  and some printing of the sheets satisfies SectionPage of RestrictionSpacesOfStationsPartII §8);
- **the cold-slot theorem** (§26, library Blues/Guard.lean, theorem blues): for a run z with
  PrismAPI, WAPI and OffBook, Guard(z) of Part III §25(c) holds: from Span(z) and NilSale(z), the
  printing q = jazz(p) satisfies Colored(q), whose fields (1)–(6) are the section, cold and plus
  pages (RestrictionSpacesOfStationsPartII §§8, 9, 19(a)), the raw sale (RestrictionSpacesOfStationsPartIII
  §9(c)), and the identification of the graphs of evaluation, branch actions and cart masks with
  the cable zones.

**Why `part-ii`.** The target is a later part of a five-part family and goes in the family's direction:
it applies Part I's tools (§§4, 6(a), 15) and proves what Part III states as contracts. By the board's
convention for later parts of a family (RestrictionSpacesOfStations, SimultaneousArithmeticRealization,
HyperfiniteLengthCategories, and the Part I triage of this family, which says so), the Base is Part I.
Parts II and III are earlier parts of the same family and are suppliers; Part V is a consumer.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file with
every open target and design on the board, with main, with the open roadmap pull requests and with
the pinned libraries (report, "Searches"). No one else plans these objects.
- *Parts II, III and V of this family* restate other library files (Ambient/Offers, Gallery, Acoustics,
  Lighthouse, Foyer). Parts II and III supply this part; Part V consumes it. Part III *states* Starry,
  Span, Colored, Guard and the Hall (§§24–26) and says in prose that this part proves Span and Guard;
  it does not prove them.
- *RestrictionSpacesOfStationsPartIII* (design #42932) derives consequences *from* the pages for
  arbitrary plates. Two of them are the general forms of facts proved here *before* the pages hold,
  for the particular maps of this part: its §3(a) (under SectionPage, vx(x, y, A) is the map of
  track A) against §10(a) here, and its §5(a) (under ColdPage, ev(s, x) is surjective for μ_s ≲ x)
  against §21(c) here. The direction is opposite and the routes differ, so neither duplicates the
  other. The README says so once, as a comparison (C4).
- *RestrictionSpacesOfStationsPartVI* (design #42956) takes SectionPage, ColdPage and PlusPage as
  fields of Fair (§2) and does not prove them. This part proves them for the plates of the run
  (§23(c), §26(1)); InterpolationAtRetainedPlacesPartV §23 carries them into Fair. Prose only here.
- *RestrictionToSynchronizedIntervals* Part I (#42327) names "the plates club(p) of
  InterpolationAtRetainedPlacesPartIV §23(b)" only to say that its own clubs are unrelated (a
  homonym). Its Part VII (#42333) says in prose that it uses none of the three pages proved here.
  Its Part IV's ribbons (internal maps Gal → ℕˢ) are not this part's ribbons.
- *Homonyms elsewhere* (the same words, other objects): ribbon, echo and tint in
  ObstructionToMixingPartIII; Budgeted in NoPatchRuleByDiagonalizationPartVIII; Scored in
  ArithmeticTensorProductFormula; crowd in ActivationOfProjectedProductsPartV; clips in
  RestrictionSpacesOfStationsPartVI and HyperfiniteLengthCategoriesPartV; bench in
  SimultaneousArithmeticRealizationPartIV; u-guarded matrices in RestrictionSpacesOfStations §3
  (not Guard(z)); "length category" in the abelian-category roadmaps (RealizationAndSimpleMindedCollections
  and others), which is not HyperfiniteLengthCategoriesPartIII §4's notion.
- *Libraries.* Neither pinned library has panels, runs, axes, benches, desks, pages or printings in
  this sense. Mathlib supplies the tools the routes name (C9).

**What this part owns.** The five filed layers, with the filed section numbers (C1). The filed layer
titles are partly library words, so the design names each layer by its mathematics. Recommended:

| Layer | Filed § | Recommended title | Content |
| --- | --- | --- | --- |
| 1 | 1–3 | Bounded lines on a panel: radix decoding, integer mixing and the entropy of a radix join | Box, Blend and their laws; replay∘record = id in a box; mix(M) and Budgeted; separation of x + m·y; released blends; the cap, recovery and no-loss bounds of a zip (standard statements) |
| 2 | 4–11 | The sections of a run: dimension, the width rule, radix joins and the section page | the ceiling; dim axis(x) = unit·res x; the width rule and the scope law; the last seat (Canopy at rolls); the strip package Bound; trimming; the stub printing with SectionPage; the sections theorem |
| 3 | 12–14 | Steps, benches and the reflection of zero cues | steps and the doubling bound (Ruzsa's inequality in the flow's form); benches and the filter of late desks; no doubling and reflection |
| 4 | 15–18 | Colours of a bench and the detection of zero values | swabs, dyes, belts and washes at a desk; colours, tints and echoes on a bench; readings along benches; detection |
| 5 | 19–26 | Cold slot maps as graphs of cable relations, joint evaluation and the cold printing | lamps, notes, marks; ribbons and castLine (ev, br, res); their laws; joint evaluation with the min formula; the cold printing jazz(p) and club(p); masks; carts; the cold-slot theorem |

**Order.** The dependencies force the filed order: Layer 2 transfers Layer 1; Layers 3–4 build the
benches and colours that Layer 5's marks read; §11 needs §§5–10 and §26 needs §§19–25 (filed
statuses). Layer 3 (§§12–14) does not use Layer 2, and §§12–14 could precede §4; the design may say
so in its Dependencies lines but keeps the filed numbers (C1).

**Imported by name and section, never restated** (ids as C3 gives them):
- InterpolationAtRetainedPlaces (Part I): spectrum wires (§4); finite subadditivity of entropy (§6(a));
  restriction systems split at notches and their dial (§15).
- InterpolationAtRetainedPlacesPartII: rolls (§1(a)); logUnit, base, slide, Canopy (§9); the dial's k
  (§11); flyers, fold, tix, Print (§17); OffBook, Pod, master, fader, widthTape and the tape bounds
  (§28); adverts, Fit, tickets, Stock (§29); NilSale and its theorem (§32); card, cube and cart
  adverts, Size, Spot, Handy (§33); Keeps and the keys (§34).
- InterpolationAtRetainedPlacesPartIII: kit tables and strut(table A) = track A, slide = track(natMat)
  (§1(b)–(c)); scope laws (§11(a)); Reach and the still bound (§15(b)–(c)); the quiet bound (§16(d));
  record, replay, albums, Range, Timbre, sing, play, shades (§17); Curtained, Released, flickers
  (§18); the run's curtain (§19(a)); panels, socks, spools, lots, floors, call, hear, the tuner
  (§20); runs, strings, unit, Feed, combine, zone, cables, pull, push, both (§21); heardEnt, heard,
  the size–image law (§22(b)); axis, sheets(run), Starry, Span, the cable floor and price, pairzone
  (§24); wheel, cartzone, Colored, Guard, the cart floor and price (§25).
- RestrictionSpacesOfStations Parts I, II, III and V (sizes, guards, slots, station parameters,
  gauges; widths, matrices, coordinates, sheets, crops, printings, the pages; grids, grid actions,
  column masks, quotes, clients, carts, the raw sale; Strip and Digits), HyperfiniteLengthCategories
  Parts I–III, PressureLawsAndTaggedPackets and its Parts III, IV, V, GlobalAndLocalRegisters (Part I),
  ActivationOfProjectedProductsPartII §2(b) (Suppliers).

**Not in this part** (prose in the Scope only, C4):
- *The family's headline* (Part V §27(c)) and its six hypotheses and their suppliers:
  ObstructionToMixingPartIII §21(b), (d); SimultaneousArithmeticRealization §§15(e), 16(a)–(b),
  17(a), (c) and its Part V §24(c); HyperfiniteLengthCategoriesPartV §2(d) with
  SimultaneousNearMinimizers §21; GlobalAndLocalRegisters §15(d) with GlobalAndLocalRegistersPartV
  §16(d).
- *Fair* (RestrictionSpacesOfStationsPartVI §2) and Launch (Part III §26(b), proved in Part V §23).
- *The prime number theorem*, which the filed Scope mentions as used inside Part III's mortality
  bound: it is Mathlib's `Chebyshev.tendsto_theta_div_atTop` (PressureLawsAndTaggedPackets' triage
  identifies the filed "PL I §15(b)" with it). Prose only; no section here needs it on a Needs line.
- *Any Riemann hypothesis or effective prime count* (Risks R4).

### Conventions (binding on the design)

- **C1, section ids.** InterpolationAtRetainedPlacesPartV (#41812) cites this part by its filed
  numbers: §§3(c), 6(d), 11, 13, 15, 15(c), 16(c), 16(d), 16(g), 17(a), 17(d), 19, 26 and 26(1).
  Part III (#41810) names §§11, 26 in prose. Every cited id exists in the filed text.
  - *Recommended:* the minor id is the filed number: Layer 1 gives 1.1–1.3, Layer 2 gives 2.4–2.11,
    Layer 3 gives 3.12–3.14, Layer 4 gives 4.15–4.18, Layer 5 gives 5.19–5.26. This is the
    arrangement of every triage of the family's suppliers.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.3, 2.1–2.8, 3.1–3.3, 4.1–4.4 and
    5.1–5.8, with one Conventions table from every filed `§k(x)` to its place.
  - Clause letters stay, and so do the numbered fields: Bound (1)–(6) of §8, the conclusions (1)–(6)
    of §26 (Part V cites §26(1)), and the clause numbers of the pages that §§10(d) and 23(c) check
    one by one (they are RestrictionSpacesOfStationsPartII §8 (1)–(9), §9 (1)–(13), §19(a) (1)–(3),
    which I checked against that filing). New clauses take primes (G1–G3).
  - Keep as names the library words that Part V uses: voiced, Blend, Tight, Short, Mild, bench,
    CardSound, echo, tint, Lamp, castLine, ribbon, jazz, club, Bound.
- **C2, citations of the sources.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by the lines of
    `build/main.tex` that the filing gives. Printed pages equal page positions (running heads
    checked): §8.2, p. 171; §8.2.3, p. 177; §15.1, p. 398; Theorem 15.1 and Definitions 15.2, 15.3,
    p. 399; §15.1.3 and Definitions 15.5, 15.6, p. 400; §15.1.4 and Definition 15.8, p. 401; §15.2,
    p. 406, with its paragraphs on the width of an integer matrix (p. 407), on one system of
    equations implying another (p. 408) and on evaluation at the critical width (p. 409). The filed
    differences (1)–(9) agree with those pages (report); keep them once, in the Scope.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range encloses exactly these declarations (report). Library names are
    written in plain type, so that the gate does not read them as pinned-library names.
    `Sec` = `EllipticRank/Ambient/Sections`, `Bl` = `EllipticRank/Ambient/Blues`, as filed.

    | § | Files: declarations |
    | --- | --- |
    | 1 | Sec/Headroom: Box, Timbre, Blend, Box.mono, Box.neg, Box.add, Box.zero, Box.replay_record, Box.eq_of_record, Blend.mono, Blend.neg, Blend.add, Blend.left, Blend.right, Blend.cap, Blend.record_cap |
    | 2 | Sec/Polyphony: mix, mix_encode, mix_track, mix_nat, mix_record, Budgeted, Box.mix, Timbre.mix, Blend.mix, budgeted_guard, budgeted_track, strut_nat, strut_nil |
    | 3 | Sec/ZipNotes: box_smul, Box.pack, separate; Sec/Audition: released_blend; Sec/Concertino: duo, Twin, linkLeft, linkRight, zip, stems, blendLeft, blendRight, hear_zip, hear_cap, hear_recover; Sec/ThroughSlot: through |
    | 4 | Sec/LinePress: Double, duet, feed_duet, smash, smash_eq, Scored, smash_rc, cube_print, cube_width, crash_limit, score_guard, scored_one, dim_ceiling, dim_zero |
    | 5 | Sec/ThroughSlot: empty_cube_width, masterFits, clips, head_clear, pair_through; Sec/NightSky: axis_dim |
    | 6 | Sec/NightSky: into_axis, axis_strut, axis_widen, star_on, strip_fits, scope_sheet, axis_track, axis_pair |
    | 7 | Sec/LastSeat: rolls_size, wire_cap, roll_pattern, roll_end, roll_tail, last_slot, seat_covers |
    | 8 | Sec/Hem: Bound, track_pass, dim_weld, weld, apart, pad, pad_pos, pad_size, tail, legal_tail, Ready, ready, reserve; Sec/VerticalStitch: reserve_red |
    | 9 | Sec/Crochet: via, legal_via, enter, approach, access, baste, legal_baste, baste_eq |
    | 10 | Sec/VerticalStitch: vx, legal_vx, vx_map, vy₂, vy, legal_vy₂, legal_vy, vy₂_map, radix; Sec/SectionSeal: stub, page |
    | 11 | Sec/Sections: widthClamp, hem_bound, span |
    | 12 | Bl/Wash: Row, Attends; Bl/Rebound: StepsTo, steps, crowd, tOh, StepsTo.bounds |
    | 13 | Bl/Backrow: Bench, ZeroCue, Desks, Pass, Off, Late, samples, off_comp, rows, late, off, carries (and an instance); Bl/Chair: tandem, lot (and instances); Bl/Chorale: tickets, pairs, off_all |
    | 14 | Bl/TwoTracks: prod_ent; Bl/Feedback: listen, noDoubling, reflect |
    | 15 | Bl/StageRight: voiced, voiced_record, active, Released.linear; Bl/Wash: Swab, dye, belt, wash, wash_mono, belt_clean, dye_clean, paints, paints_one; Bl/Groove: groove; Bl/Headset: Tight, Tight.mono, from_box, dye_sub, dye_track; Bl/ExitMusic: washed_out |
    | 16 | Bl/Dyestuff: Swab, dye, belt, belt_one, belt_add, belt_mul, wash, soaked, Dye, paint, tint, tint_one, tint_add, tint_mul, dye_soaked (and the rinse lemmas); Bl/Amplifier: loud, loud_fits, Tight, tight_mono, Short, Mild, mild, short_spool, tight_diff, paint_match, dye_track; Bl/Echo: Note, read, read_spec, echo, echo_zero, echo_mono, echo_tint_mono, echo_spec, echo_diff, echo_track |
    | 17 | Bl/Echo: axis_read, Bench.short_cube, axis_diff, axis_plus, echo_track (second); Bl/Playback: CardSound, code, short_pull, short_push, wash, echo, playback; Bl/Chorister: wash_off, wash_sub, wash_test |
    | 18 | Bl/Mortal: washed, kill_cube, detect, detect_eq; Bl/Chorister: detect_all |
    | 19 | Bl/MapLight: Lamp, lamp_live, lamp_extra, lamp, Lamp.mono, Lamp.mu; Bl/MarkerInk: fits, V, X, note, note_axis, note_zero, note_add, note_injective, note_view, pair_sub, mark, mark_zero, mark_add, marked_ext, sheet_dim |
    | 20 | Bl/Stalls: hull_eq, den_prod, ribbon, legal_ribbon, deny, ribbon_zone, ribbon_dim, ribbon_play, ribbon_graph; Bl/Intermission: castLine, legal_castLine, cast_graph, cast_zone, cast_mark, ev, br, res, legal_ev, legal_br, legal_res, ev_mark, br_mark, res_mark, ev_self |
    | 21 | Bl/ChorusLaws: res_ev, res_br, br_one, br_add, br_mul, br_full; Bl/Louder: louder, louder_note, ev_louder, ev_epi, desc_note, ev_vx |
    | 22 | Bl/AllCast: x_dim_sum, reach_only, reach_rank, concert, split_bijective |
    | 23 | Bl/Jazz: wise, jazz, club, kept_sections, club_ev_vx, club_cold, club_plus |
    | 24 | Bl/FullHouse: sold_out, mask_fee; Bl/CoverCharge: duetMask, mem_duet, sold_one, sold_duet, duet_widen, mm_guard |
    | 25 | Bl/SoloLane: bypass, side_off, solo_wash, solo_lane, cart_playback; Bl/InkCart: castBox, castCart, den_box, box_dim, castCart_zone, castCart_dim, castCart_lane; Bl/ReturnTickets: lane, samples, gen, targetCart, target_lane, target_vert, sold_cart, cart_zone |
    | 26 | Bl/Guard: club_sale, colored_jazz, blues |

  - The located files that the filing names for Parts I–III and V (Gallery, Acoustics, Offers,
    Lighthouse/CastOff, Dense/Canopy and others) are cited by those parts; here they are prose.
  - Both the manuscript and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs.
- **C3, citations of the suppliers.** Every supplier triage keeps the filed number as the minor id,
  so filed `§k(x)` of a supplier becomes `L.k(x)`, L the layer of k. The design cites the ids the
  READMEs carry when it writes, and rechecks each; a Conventions table absorbs any renumbering.

  | Supplier (state) | Filed citation here | Id |
  | --- | --- | --- |
  | InterpolationAtRetainedPlaces (triaged; its C1) | §4, §6(a), §15 | 1.4, 2.6(a), 4.15 |
  | InterpolationAtRetainedPlacesPartII (no triage yet; layers §§1–9, 10–15, 16–19, 20–27, 28–34) | §1(a), §9, §11, §17, §§28–29, §§32–34 | 1.1(a), 1.9, 2.11, 3.17, 5.28–5.29, 5.32–5.34 |
  | InterpolationAtRetainedPlacesPartIII (no triage yet; layers §§1–2, 3–10, 11–12, 13–19, 20–26) | §1, §11(a), §§15–19, §§20–25 | 1.1, 3.11(a), 4.15–4.19, 5.20–5.25 |
  | PressureLawsAndTaggedPackets (accepted; roadmap pull request #7656, README ids) | PL I §2(b) (domination with a spectator), §2(c) (flow laws, reindexing), §3, §4, §5(b), §5 | 1.7, 1.8, 1.9, 2.1, 2.3, 2.5 |
  | PressureLawsAndTaggedPacketsPartIII | §7, §8, §9(c)–(d) | 3.7, 3.8, 4.9(c)–(d) |
  | PressureLawsAndTaggedPacketsPartIV | §1(f), §3(a) | 1.1(f), 2.3(a) |
  | PressureLawsAndTaggedPacketsPartV | §§1, 2(e) | 1.1, 1.2(e) |
  | RestrictionSpacesOfStations | §3(c), §6, §7(c) (C5), §§17–19 | 1.3(c), 1.6, 1.7(c), 5.17–5.19 |
  | RestrictionSpacesOfStationsPartII | §§1–5, §7, §8, §9, §13, §19(a) | 1.1–1.5, 2.7, 3.8, 3.9, 3.13, 5.19(a) |
  | RestrictionSpacesOfStationsPartIII | §7(a)–(b), §8, §9, §9(c) | 2.7(a)–(b), 2.8, 2.9, 2.9(c) |
  | RestrictionSpacesOfStationsPartV | §9(b) | 2.9(b) |
  | HyperfiniteLengthCategories, Parts II, III | as filed | `k.n` with k the filed number (their briefs) |
  | GlobalAndLocalRegisters | §§7–9, §13(iv)–(v) | 3.7–3.9, 5.13(iv)–(v) |
  | ActivationOfProjectedProductsPartII | §2(b) | 1.2(b) |
  | BooleanCircuitsAndBitArithmetic (roadmap pull request #7729) | "§4(b)" (two's complement) | 4.2, comparison only |

- **C4, direction of supply.**
  - The Needs lines cite only earlier sections of this part, the suppliers of C3 (BooleanCircuitsAndBitArithmetic
    excepted) and Mathlib.
  - They cite no consumer and nothing of the "Not in this part" list. Part III must keep its own
    mentions of §§11 and 26 in prose (otherwise Part III ↔ Part IV is a cycle); Part IV needs Part III,
    not the reverse.
  - Comparisons with no edge: BooleanCircuitsAndBitArithmetic 4.2 (§1's Known line);
    RestrictionSpacesOfStationsPartIII §3(a) and §5(a) (at §§10(a) and 21(c)); the manuscript and
    the library. §12's Classification ("an application of Ruzsa's inequality with a homomorphism in
    the flow's form") stays.
- **C5, corrections to definitions, routes and Needs lines.**
  - *Do not define again what a supplier defines.* §7 defines logUnit(n) = ★⌊n/log 2⌋ and
    base(n) = 2^logUnit(n), and §5(a) defines slide(m) = strut(m·1). These are
    InterpolationAtRetainedPlacesPartII §9's (logUnit, base, slide), and Part III §1(c) states
    slide(d) = track(natMat d) and strut(table A) = track A for OK A. Cite them; §6(f)–(g) cite Part III
    §1(c) beside RestrictionSpacesOfStationsPartIII §7(b).
  - *§6(f):* "n exceeds every standard power of v(sharp)" is RestrictionSpacesOfStations §7(c)
    (T⁴ ≺ n at v(sharp) with 1 ≺ T there), which the route of RestrictionSpacesOfStationsPartII §2(d)
    only uses. Cite §7(c) of RestrictionSpacesOfStations and add it to §6's Needs line.
  - *§8(c):* step(p, x) is RestrictionSpacesOfStationsPartII §2(d)'s; RestrictionSpacesOfStationsPartV
    §9(b) supplies Strip and Digits(q, step(q, y), y). Cite both for what each gives.
  - *§12(b):* the route needs the flow laws of the theater's flow, from the first clause of
    PressureLawsAndTaggedPacketsPartIV §3(a). That section is filed under WAPI; the library proves
    the flow-law clause with no WAPI (Bl/Rebound.lean, StepsTo.bounds, which applies the kit's flow
    laws). The design cites the form that PL-IV's README states. If that form carries WAPI, §12(b)
    carries WAPI too (discharged by PL III 4.9(d), G1); it never drops a hypothesis silently.
  - *§1 against Part III §17(b):* §1 is the form for T-families of songs (lines) of Part III §17(b)'s
    Range and Timbre laws and entropy bound; its route cites them. The README restates neither Range
    nor Timbre.
  - *§9:* the route is the disjoint case of the second isomorphism theorem. See G3.
  - *Starry, Span, Colored, Guard* are Part III §§24(b)–(c), 25(b)–(c). The README cites them and
    states what this part proves about them; it does not define them again.
- **C6, names.** The filing gives one name to two objects in several places, inside this part or
  against its suppliers. Consumers cite clause ids, so renaming in prose is safe; keep the library
  names of C2's table and say once which is which.
  - *Pass*: RestrictionSpacesOfStationsPartII §2(b)'s Pass(x, y, A) (used in §§8, 10, 16, 21) and
    §13's Pass(d, f) = ★StepsTo. Rename the second (e.g. "Steps(d, f)").
  - *res*: the residue map res = res_G (HyperfiniteLengthCategoriesPartII §6) and the restriction
    res(s, t) of §20(c). Write the restriction always with its two slots.
  - *Box*: §1's Box(w, x) and Part I §8's Box (the integer box of a good flow). *duo*: §3's duo(k, l)
    and Part I §17(d)'s duo. *mark*: §19's mark_b(s, p) and Part I §1's marks. *dye, paint*: §15's
    dye and §16's paint and Dye(s) against Part I §2's dyes of shades and §21's paints. Say once that
    they differ.
  - *pad*: §8(c)'s pad(y) = q^step(q, y) against the scenery's pad and Part II §33's pads. Rename
    §8's (e.g. "the step power").
  - *zip*: §3's zip(a, b, M) and RestrictionSpacesOfStationsPartV §9(d)'s zip(u, v) of grounds,
    which Part V also uses.
  - *Tight, wash*: §15's Tight(x, w, f) and wash(d, s) at a desk, and their transfers Tight_b and
    wash(d, s, c) of §16. Keep both, with the subscript.
  - *Guard*: Part III's Guard(z) and RestrictionSpacesOfStations §3's u-guarded matrices (§2(c) here).
  - The homonyms in other roadmaps (Scope) are recorded once.
- **C7, hypotheses in every clause.** The filing puts standing hypotheses at the head of layers and
  sections: Layer 2 ("z a run with PrismAPI and OffBook"); Layer 5 ("PrismAPI and OffBook, Starry
  from §19(d) on"); §15 ("wash, (a), (b) and (d) under PrismAPI"); §16 ("With PrismAPI from here on",
  "With OffBook: (b)–(g)"); §§17, 18, 21, 22, 23, 24(c), 25, 26. Every statement in the README and in
  `Suggested.lean` carries its own hypotheses; a bulleted clause repeats the hypothesis of its
  sentence. In particular:
  - §16(a) needs no OffBook; (b)–(g) do.
  - §22(a) holds without WAPI; (b)–(d) need it, and (b) needs I hyperfinite.
  - §25(b) holds on a bench with neither Starry nor WAPI; (a)'s last clause and (c) need WAPI; (a)
    and (c)'s second sentence need NilSale, a client and a filled cart.
  - §13(b) and the second clause of §13(c) need OffBook (and PrismAPI for the existence of benches).
  - §19(a)'s "s.t ≤ bar for live and plus slots" is the Lean's comparison of scales (T2), and
    §19(c) needs WAPI.
  - §24(a)–(b) are statements about any length category; only (c) is about a run.
  - "I of the lowest universe" in §§18, 22 is RestrictionSpacesOfStationsPartII §9(2)'s condition;
    keep it as filed.
- **C8, statuses.** Keep the filed statuses and their meaning (T1: complete route from Mathlib, cited
  and earlier sections, inequalities written; T2: exact statement, the Lean's steps named).
  - *T2:* §4 (definitions; T2), §5, §6, §7(a), §16, §17, §18, §22, §25(a)–(b), and §19(a)'s scale
    comparison.
  - *T1 given cited:* §7(b)–(d) (given (a)); §11 (given §§5–10); §15 (given the cited); §26 (given
    §§19–25).
  - *T1 or definitions:* everything else.
  - The design writes the inequalities out, as the filing does for §§1, 3 and 7. It never raises a
    T2 to T1 without a complete route. I checked the arithmetic of §§1(a)–(b), 3(b), 3(d), 3(f) and
    7(b) (report).
- **C9, the acceptance test.**
  - *Statable from Mathlib alone:* the integer core of §1(b) (an integer c with |c| ≤ e^w and
    2e^w < 2^k is the least absolute residue of its class modulo 2^k, by `ZMod.valMinAbs_spec`), the
    integer form of §3(a)–(b) (radix separation of x + m·y for integer vectors in boxes), and the
    inequality of §7(b) (n ≤ ⌊n/log 2⌋·log 2 + 1 for n ≥ 1). Use only the Mathlib modules needed
    (`Mathlib.Data.ZMod.ValMinAbs`, `Mathlib.Analysis.SpecialFunctions.Log.Basic`,
    `Mathlib.Analysis.SpecialFunctions.Exp` and the like), not all of Mathlib.
  - *Everything else* needs the `Suggested` modules of the suppliers (HyperfiniteLengthCategoriesPartIII's
    length categories, RestrictionSpacesOfStationsPartII's pages, Part III's runs and contracts).
    If they are on main when the design writes, `Suggested.lean` imports them and states §11 and §26
    (and G1–G2, and G3 if this part owns it). Otherwise these are recorded as not statable, as the
    family's other triages do.
  - No sorried data and no `set_option`. The library files set `synthInstance.maxSize` and local
    `implicit_reducible` attributes; these must not be copied.
  - Mathlib names the routes use (all checked at the pin): `ZMod.valMinAbs_spec`,
    `Filter.atTop_neBot`, `Filter.eventually_atTop`, `Matrix.mulVec_injective_iff_isUnit` (over a
    field; §21(b)'s "an injective square matrix is a unit"), and, in prose only,
    `Chebyshev.tendsto_theta_div_atTop`.
- **C10, size and presentation.** Twenty-six sections with long clause lists. State the definitions of
  a section first, then its lettered clauses; give Bound (1)–(6) (§8), the page clauses checked in
  §§10(d) and 23(c), and §26's (1)–(6) as numbered lists; state the comparisons with M2 once, in the
  Scope (the filed differences (1)–(9)).

## Final targets

Each filed section is a final target at the filed generality and with its filed status (C8). The
locator `filed §k(x)` is the section and clause of the filed text; library locators are C2's. The
statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status |
| --- | --- | --- | --- |
| T1 | §1 | Box, Blend; (a) their laws; (b) radix decoding; (c) the entropy bound of a blend | definitions; T1 |
| T2 | §2 | mix(M); (a) mix of tables, scalars, records; (b) Budgeted; (c) guarded matrices and tables are budgeted; (d) strut of scalars | definitions; T1 |
| T3 | §3 | duo, links, zip; (a) scaling boxes; (b) separation; (c) released blends; (d) the cap; (e) recovery; (f) no loss | definitions; T1 |
| T4 | §4 | duet, smash, Scored; (a) the image of a duet; (b) the ceiling; (c) scope gives Scored; (d) dim axis ≤ unit·res | definitions; T2 |
| T5 | §5 | (a) the radix floor; (b) dim axis(x) = unit·res x | T2 |
| T6 | §6 | (a)–(b) the width rule; (c) Starry; (d) Strip gives Size; (e) the scope law; (f) integer matrices on axes; (g) radix joins | T2 |
| T7 | §7 | (a) rolls and the wire bound; (b) the tape arithmetic; (c) the kernel on axis(1); (d) Canopy at rolls | (a) T2; (b)–(d) T1 given (a) |
| T8 | §8 | Bound(z); (a)–(c) Pass, radix joins, the step power, tails and Ready | definitions; T1 |
| T9 | §9 | via, baste, trimming (the disjoint second isomorphism theorem; G3) | definitions; T1 |
| T10 | §10 | vx, vy₂, vy; (a)–(b); (c) the stub printing; (d) SectionPage for (z, stub(z)) under Bound(z) | definitions; T1 |
| T11 | §11 | **the sections theorem**: (a) Bound for the run's sheets; (b) Span(z) | T1 given §§5–10 |
| T12 | §12 | StepsTo, crowd, tOh; (a) steps exist under Laws; (b) the doubling bound | definitions; T1 |
| T13 | §13 | benches, ZeroCue, late desks, rows(b); (a)–(e) | definitions; T1 |
| T14 | §14 | (a) no doubling; (b) reflection | T1 |
| T15 | §15 | voiced, swabs, dye, belt, wash; (a) laws; (b) paint; (c) Tight; (d) the hearing bound | definitions; T1 given cited |
| T16 | §16 | colours on a bench: soaked, Dye(s), paint, tint, loud, Short, Mild, read, echo; (a)–(g) | definitions; T2 |
| T17 | §17 | readings along benches; (a)–(e); CardSound | T2 |
| T18 | §18 | detection; (a)–(d) | T2 |
| T19 | §19 | Lamp, note, mark; (a)–(d) | definitions; T1 (the scale comparison of (a) T2) |
| T20 | §20 | ribbon, castLine, ev, br, res; (a)–(d) | definitions; T1 |
| T21 | §21 | laws of ev, br, res; louder; (a)–(d) | T1 |
| T22 | §22 | joint evaluation; (a) dim of the product; (b)–(c) the min formula; (d) two apart lamps | T2 |
| T23 | §23 | (a) res is a restriction system split at notches; (b) jazz, club; (c) the three pages of club(p) | definitions; T1 |
| T24 | §24 | (a)–(b) the relation lemma in a length category; (c) duetMask, ribbons, MM | T1 |
| T25 | §25 | castBox, castCart, targetCart; (a)–(c) | definitions; (a), (b) T2; (c) T1 |
| T26 | §26 | **the cold-slot theorem**: Guard(z), with Colored's fields (1)–(6) | T1 given §§19–25 |

### General statements beside the filed ones (principle 3)

- **G1, the headlines hold without PrismAPI and WAPI.**
  - *Why:* PrismAPI and WAPI are propositions. PressureLawsAndTaggedPacketsPartIII §8 (3.8) proves
    PrismAPI, and its §9(d) (4.9(d)) proves WAPI (the composition of §9(c) with §8; the library makes
    it inside EllipticRank/Production.lean). The filed §§11 and 26 assume them as instance arguments.
  - *What the design states:* §11(a′) and §11(b′): for every run z with OffBook, Bound holds for its
    sheets and Span(z) holds; §26′: for every run z with OffBook, Guard(z) holds. Each is T1 from the
    filed clause and PL III 3.8, 4.9(d). The README says once that every clause of Layers 2–5 stated
    under PrismAPI or WAPI holds without them, for the same reason.
  - *What stays:* the filed forms, which Part V cites, unchanged. RestrictionSpacesOfStationsPartVI
    (its G2) and InterpolationAtRetainedPlaces (its G1) do the same.
- **G2, every run with OffBook has a coloured printing.**
  - *Statement* (§26″): for every run z with OffBook, some printing q of sheets(z) satisfies
    Colored(q) (Part III §25(b)), namely q = jazz(p) for the printing p of Span(z).
  - *Route:* §11(b′) gives Span(z); InterpolationAtRetainedPlacesPartII §32's theorem gives NilSale(z)
    under OffBook and PrismAPI; §26′ gives Colored(jazz p). T1 given cited (Part II §32 is T2).
  - *Why it belongs here:* it is what the contracts are for. The library has no single declaration for
    it; Part V §24(b) makes this composition inside its route (Foyer/Engagement.lean), and Part V may
    then cite §26″ directly.
- **G3, the second isomorphism theorem in a length category.**
  - *Statement:* for zones (or subobjects) Y, T of a wire in a length category at a scale
    (HyperfiniteLengthCategoriesPartIII §§4, 9), the map Y/(Y ⊓ T) → (Y ⊔ T)/T induced by the identity
    (HLC III §§10(a), 14(a)) is bijective; hence dim((Y ⊔ T)/T) = dim Y − dim(Y ⊓ T).
  - *Route:* its kernel is (Y ⊓ T)/(Y ⊓ T) (HLC III §§12(b), 14(a)), so it is injective; the dimensions
    agree by modularity, dim(Y ⊔ T) − dim T = dim Y − dim(Y ⊓ T) (HLC III §9(c)); injective with equal
    dimensions is bijective (HLC III §13(a)). T1.
  - *Relation to §9:* §9's bijectivity of Y → via(Y, T) is the case Y ⊓ T = ⊥; the filed route already
    calls it so. §9 stays as filed (via and baste are used by §10) and its route cites G3.
  - *Owner, in this order of preference:* (1) if HyperfiniteLengthCategoriesPartIII's README states
    it, cite it; (2) otherwise record a planned addition to HyperfiniteLengthCategoriesPartIII (its
    quotient section, filed §14) in `additions.json`, with supplier HyperfiniteLengthCategoriesPartIII
    and the statement above, and cite it in the form the gate accepts for planned additions; (3) if
    neither is possible, state it here as §9(c), T1. I searched: HLC III's filed text has quotients,
    descending maps and modularity, but not this theorem; no roadmap on main or in an open pull
    request states it for length categories (report).

No other filed statement is a special case of a more general one that the sources support:
- Layer 1 is stated for every production and panel, §§8–10 for every plain sheets with Bound,
  §§12–14 for every ore and bench, §24(a)–(b) for every length category.
- The runs of §§11 and 26 are the library's objects; the general form over them is G1–G2.
- §§19–25 are stated at every lamp, width, client and filled cart, as the pages ask.

## Suppliers

Only PressureLawsAndTaggedPackets (`merge-order/ORDER.txt` line 61) and BooleanCircuitsAndBitArithmetic
(line 548, comparison only) are in the merge order; the others are board designs or targets, and
all must precede this roadmap. I checked every id below in the supplier's filed text (report). Ids
are cited as C3 says.

- **InterpolationAtRetainedPlaces** (Part I; target #41808, triaged `design`): §4, §6(a), §15.
- **InterpolationAtRetainedPlacesPartII** (#41809, claimed): §1(a); §9; §11; §17; §28; §29; §32 (with
  its theorem, for G2); §33; §34.
- **InterpolationAtRetainedPlacesPartIII** (#41810, claimed): §1(b)–(c); §11(a); §15(b)–(c);
  §16(d); §17(a)–(c); §18(a)–(c); §19(a); §20(a)–(b); §21; §22(b); §24(a)–(e); §25(a)–(d).
- **PressureLawsAndTaggedPackets** (accepted; roadmap pull request #7656): 1.7, 1.8, 1.9, 2.1, 2.3, 2.5.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): §7 (PrismAPI); §8 and §9(c)–(d) (G1).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520): §1(f); §3(a), first clause (C5).
- **PressureLawsAndTaggedPacketsPartV** (design #42579): §1 (decks); §2(e) (Ruzsa's inequality with a
  homomorphism, its last form).
- **RestrictionSpacesOfStations** (design #42910): §3(c) (last clause); §6; §7(c) (C5); §§17–19.
- **RestrictionSpacesOfStationsPartII** (design #42933): §1(a)–(b); §2(b)–(d); §3(a)–(c); §4(b); §5;
  §7; §8; §9; §13; §19(a).
- **RestrictionSpacesOfStationsPartIII** (design #42932): §7(a)–(b); §8; §9(a)–(c). Its triage lists
  exactly these for this part.
- **RestrictionSpacesOfStationsPartV** (design #42941): §9(b).
- **HyperfiniteLengthCategories** (design #42849): §§4–12 (internal types, transfer §5, legality).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1(a)–(b); §2; §6; §7; §12.
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §4; §7(b)–(d); §§9–10; §11(b)–(d);
  §12(b)–(c); §13(a)–(b); §14(a); §16; §17; and G3's planned addition.
- **GlobalAndLocalRegisters** (design #42955): §§7–9; §13(iv)–(v). Its triage lists §§7–9, 13(iv),
  13(v) (and §15(d) in the Scope) for this part.
- **ActivationOfProjectedProductsPartII** (design #42698): §2(b).
- **Mathlib:** the names of C9.
- **Compared only, with no edge:** BooleanCircuitsAndBitArithmetic 4.2 (roadmap pull request #7729);
  RestrictionSpacesOfStationsPartIII §§3(a), 5(a); the manuscript and the library.

**Prose only (C4):** InterpolationAtRetainedPlacesPartV; RestrictionSpacesOfStationsPartVI §2;
ObstructionToMixingPartIII §21(b), (d); SimultaneousArithmeticRealization §§15(e), 16(a)–(b), 17(a),
(c) and its Part V §24(c); HyperfiniteLengthCategoriesPartV §2(d); SimultaneousNearMinimizers §21;
GlobalAndLocalRegisters §15(d) and its Part V §16(d); Mathlib `Chebyshev.tendsto_theta_div_atTop`.

**Cycles.** None, provided Part III keeps its mentions of §§11 and 26 in prose (C4). No other supplier
names this part except as a consumer in its triage.

**Merge order:** after every supplier above (in particular after InterpolationAtRetainedPlaces,
its Parts II and III, and HyperfiniteLengthCategoriesPartIII), and before
InterpolationAtRetainedPlacesPartV.

## Consumers

I read the issue texts (data) of the open targets of this family and of the families that cite it.
Every id they cite exists in the filed text, with the meaning the filing gives it.

- **InterpolationAtRetainedPlacesPartV** (#41812): §3(c) (released blends), §6(d) (Strip gives Size),
  §11 (the hall's sections), §13 (benches), §15 and §15(c) (voiced lines; Tight is monotone),
  §16(c), (d), (g) (short spools; differences of tight readers; tracks), §17(a), (d) (short cube
  readers; card sounds), §19 (lamps; its owned-elsewhere line names §§13, 16–17, 19), §26 and
  §26(1) (the guard; the three pages). Its §23 builds Fair from
  §26(1) and its §27(c) takes §§11 and 26 as the hall's sections and guard. G2 (§26″) is the
  composition its §24(b) makes.
- **In prose only:** InterpolationAtRetainedPlacesPartIII §§24(c), 25(c), 26(c) (the contracts proved
  here); InterpolationAtRetainedPlaces and its Part II (Scope); RestrictionToSynchronizedIntervalsPartVII
  (#42333; uses none of the three pages); RestrictionToSynchronizedIntervals (#42327; club(p) of §23(b)
  named as a homonym).
- Through Part V, the family's headline enters the collection's production theorem, which the
  filed "why" puts under ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
  TateShafarevichFiniteness.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf` in the preprint's folder.
  - Licence: Apache-2.0, class author-page, certified in `sources.toml`. Same key and file as the rest
    of the family.
  - Locators: as in C2 (Scope only; comparisons).
- **OAI26lib.** The formal library in the same repository, `lean/OAI`, at commit 25d68c0.
  - Licence: Apache-2.0, class author-page, certified.
  - Keyed by `EllipticRank/Ambient/Sections/Headroom.lean`. The other 44 restated files of C2's table
    were read at the same commit through the sources service.
  - Cite by file and declaration name.
- No other book or paper is cited: the filing restates all routes, and the standard facts it uses are
  Mathlib's (C9). Nothing is missing, and `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet designed, two of them not yet triaged.** Parts II and III of this family
  (#41809, #41810) are claimed but have no triage file; their ids in C3 assume the family's
  convention (minor id = filed number). Of the other suppliers only PressureLawsAndTaggedPackets is a
  package. A supplier design that renumbers, splits a section or states a clause in another form
  breaks a citation here. The design rechecks every id against the README it cites (C3).
- **R2. A small acceptance test.** Only the integer cores of §§1(b), 3(a)–(b) and the inequality of
  §7(b) are statable from Mathlib alone (C9). The two headlines wait for the suppliers' `Suggested`
  modules, as for every other part of the family.
- **R3. T2 statements rest on the library.** §§4–6, 7(a), 16–18, 22 and 25(a)–(b) have routes that
  name the Lean's steps and leave the comparisons among scales to its tactics. The sources are
  machine-written and unrefereed. The design must not present T2 as T1 (C8).
- **R4. The family's end.** The headline's fourth hypothesis comes from SimultaneousArithmeticRealization
  §17(c), whose route ends in an effective prime count equivalent to the Riemann hypothesis (the
  Part I triage, R4). This part asserts none of it, and neither does the README (C4).
- **R5. Names** (C6). Pass, res, Box, duo, mark, dye, paint, pad, zip, Tight, wash and Guard collide
  inside the family or with other roadmaps. Without C6's renamings the README is ambiguous where they
  meet.
- **R6. G3's owner.** If HyperfiniteLengthCategoriesPartIII's design refuses the addition, §9(c) holds
  it here; that is a few lines more, with no mathematics missing.
- **R7. Hypotheses of PL-IV §3(a)** (C5). If PressureLawsAndTaggedPacketsPartIV's README keeps WAPI on
  the flow-law clause, §12(b) carries WAPI; with G1 nothing is lost, but the clause changes.
