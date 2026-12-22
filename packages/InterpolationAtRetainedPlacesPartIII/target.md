Verdict: part-ii
Name: InterpolationAtRetainedPlacesPartIII
Base: InterpolationAtRetainedPlaces
Owner: none

# Interpolation at retained places, Part III: integer tables and block arrows of a view; rank criteria and the action of tables and scalars on the hall; the target Delivered and its reduction to six hypotheses; strict entropy bounds, released albums and sharp masks; panels, cables, sections and the contracts of a run

This target was filed as board issue #41810. The filed text (`packages/InterpolationAtRetainedPlacesPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict, the
conventions C1–C11 and the general statements G1–G2 that bind the design. The report
(`reports/TARGET-InterpolationAtRetainedPlacesPartIII.md`) records the searches and the checks.

The most important items:
- **C1.** Six open targets cite this part by its filed numbers: Parts IV and V of the family, and
  RestrictionToSynchronizedIntervals Parts II, III, VII and VIII. Keep the numbers readable.
- **C5.** The proof of §14 uses three steps of the proof of PressureLawsAndTaggedPacketsPartIV §6 (an
  offer on a tube, a move, and the bound for one entry), which that part does not state as clauses.
  The design settles this as C5 says.
- **C6(a).** The "qualitative prime number theorem" is Mathlib's `Chebyshev.tendsto_theta_div_atTop`,
  not a section of PressureLawsAndTaggedPackets.
- **G1.** PrismAPI and WAPI are propositions that PressureLawsAndTaggedPacketsPartIII §§8 and 9(d)
  prove, and the prime number theorem is in Mathlib. Every clause stated under them is also a
  final target without them.

## Scope

**The family.** InterpolationAtRetainedPlaces has five parts. This target is Part III.

| Part | Roadmap | Target | State | Subject |
| --- | --- | --- | --- | --- |
| I | InterpolationAtRetainedPlaces | #41808 | triage `design` submitted (board pull request #43027) | tagged marks, packets and discounts |
| II | InterpolationAtRetainedPlacesPartII | #41809 | claimed, no triage file yet | stage data, premises, menus and supply |
| III | InterpolationAtRetainedPlacesPartIII | #41810 (this) | | racks, the hall, the target Delivered, mortality, cables |
| IV | InterpolationAtRetainedPlacesPartIV | #41811 | available | sections and cold slots |
| V | InterpolationAtRetainedPlacesPartV | #41812 | available | the hot realisation and the performance |

The family restates the source collection's Lean proof of its theorem on raw stations, the Lean form
of M2 Theorem 15.1 "Interpolation at all retained places" (p. 399). The family's headline, the
performance, is Part V §27(c) (library: `EllipticRank/Ambient/Perform.lean`, perform). It proves
Delivered, which this part states (§11(f)).

**What this part contributes.**
- It states the target, Delivered (§11(f)).
- It proves the premiere theorem (§12(c)). That theorem reduces Delivered to six named hypotheses,
  a predicate with Choreography (Part II §19(c)) and Virtuosity (§12(b)).
- It builds the tools that Parts IV and V use to prove Virtuosity:
  - the integer tables and block arrows of a view (Layer 1);
  - the action of tables and scalars on the hall (Layer 2);
  - the strict entropy bound and sharp masks (Layer 4);
  - panels, cables and the three contracts of a run, Span, Guard and Launch (Layer 5).

**Why `part-ii`.** No roadmap on main, in an open pull request, on the board or in the pinned
libraries owns these objects (report, "Searches"). The target continues Parts I and II of the same
family in the same direction: it cites them on its Needs lines, and Parts IV and V cite it. Part I's
triage gives Part I the verdict `design` and Parts II–V the verdict `part-ii` on Part I, as
RestrictionSpacesOfStations and ObstructionToMixing did. The filed name fits.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board (report).
- *Parts I, II, IV and V of this family* restate other files: Part I `RankCircuits/{Frost, Rectangle}`
  and `EllipticRank/Flux`; Part II `Ambient` (Budget, Scenery, Production, Playhouse, Offers, Menu,
  Supply) and `Arrow/{Raw, Refrain, Stencil}`; Part IV `Blues` and `Sections`; Part V `Marina`,
  `Tide`, `Foyer`, `Lighthouse` and `Perform`. No file restated here is restated there. Parts I and II
  are suppliers, and Parts IV and V are consumers.
- *ObstructionToMixingPartII §1* defines actions of a stock on an object. §10 here builds one such
  action, the concert, and cites §1. *ObstructionToMixingPartIII §21* owns the veto and the goal,
  which are cited here.
- *RestrictionToSynchronizedIntervalsPartVIII* (#42334) restates `Arrow/{Activate, Jam, AtHome,
  Little, Keeps, Session, SetList}` and the `Desk` files, including `Desk/Curtain.lean`, a different
  file from `Arrow/Curtain.lean` here. Its routes cite §§2, 4, 6, 10–12 here, so it is a consumer.
- *VerticalFluxReductionPartIII* (#42193) has a compiled action on a housing (`Flux/Action.lean`) and
  restates `Flux/Unwrap.lean`. That is a different object and file from `Gate/Unwrap.lean` (§5 here).
  It cites Part I §21 of this family, not this part.
- *GlobalAndLocalRegisters I and V* own mills, zones, readers and deliveries, which are cited here.
  *RestrictionSpacesOfStationsPartVI* owns boats, Fair and Regatta, also cited.
- *HyperfiniteLengthCategoriesPartIII* owns length categories, relations, maps, kernels and weights.
  §§3–4 apply them to whole objects; G2 is a general corollary that it does not state.
- *Libraries.* Neither pinned library has length categories in this sense, halls, cables or
  showpieces. RealizationAndSimpleMindedCollections (open pull request #3787) uses "length
  category" for an abelian category whose objects have finite length. That is a homonym.

**What this part owns, worked back from §12(c).**
- The premiere theorem (§12) needs the target and its parts (§11): showpieces, scope laws,
  souvenirs, Imprint, Signed and Premiere.
- A showpiece carries, for every view and rack, a grid motor on a chassis. So it needs:
  - the integer tables of a kit and the block arrows of a rack (Layer 1, §§1–2);
  - the action of the performance's stock on the hall, through rank criteria read at good worlds
    (Layer 2, §§3–10).
- Parts IV–V prove Virtuosity from the following, so they are owned here too:
  - the strict entropy bound and its consequences for released albums and sharp masks (Layer 4,
    §§13–19);
  - panels, runs, cables, sections and the contracts of a run (Layer 5, §§20–26).
- §27 compares the part with the manuscripts and states nothing.

**Layers.** The filed layer titles are library words. The design names each layer by its
mathematics and keeps the filed section numbers (C1). Recommended:

| Layer | Filed § | Recommended title | Content |
| --- | --- | --- | --- |
| 1 | 1–2 | Integer matrices of a kit and block arrows of a view | integer tables; racks, the gauge and the chassis of a playhouse |
| 2 | 3–10 | Rank criteria in a length category and the action of tables and scalars on the hall | rank queries; intertwiners, repetition, restriction; convex extras and audits of a mill; hall and booth; gate and scalar operators; echoes; the laws; concert, recital, home objects |
| 3 | 11–12 | The interpolation target and its reduction to six hypotheses | showpieces, souvenirs, Premiere, Delivered; the premiere theorem |
| 4 | 13–19 | Strict entropy bounds for signals tagged at cores of stamps | dial inequalities; the strict entropy bound; cores and reach; seats; recordings and shades; released albums; sharp masks |
| 5 | 20–26 | Panels, cables and the contracts of a run | panels and cues; runs, cables and feeds; plain and tapped reads; axes and Span; the cold contract and Guard; Launch and the record of the contracts |

**Order.** Each layer uses earlier ones: §2 uses §1, §10 uses §2, §11 uses §§2, 6 and 10, §19 uses
§18, and §§24–26 use §§11, 19, 21 and 23. The filed order is the one the dependencies force.

**Imported by name and section, never restated** (ids as C3 gives them):
- HyperfiniteLengthCategories I (internal types, ★, transfer, internal maps, packing), II (orders of
  magnitude, scales, moderate and tiny, R_G, res, val, residue sums, Ej_j, EjS_j), III (signatures,
  length categories, zones, objects, relations, maps, kernels, rank–nullity, products, weights) and
  V §2(d) (Ready).
- RestrictionSpacesOfStations:
  - I: sizes, kits, stamps, station parameters, whole objects and byMap, gauges, reductions;
  - II: widths, matrices, coordinates and act, chassis, printings, the pages, Gauges, PlusPage;
  - III: grids and grid actions, column masks, quotes, clients, carts, Sale, mesh parameters,
    Watered;
  - VI: boats, Fair, Regatta.
- GlobalAndLocalRegisters I: inputs, good worlds, registers, Ore, fine, projection, the entropy
  reader, the mill, deliveries.
- SimultaneousArithmeticRealization I: stocks, signed cell tables, scalars, Missing, Square, Ready;
  dials, stages, theaters, site masses; items, scripts, casts, Direct, lyrics, Echo, Voice, extra;
  Audience, Hospitality, Uniform.
- SimultaneousFeasibilityOfPrices I §7; ActivationOfProjectedProductsPartII §§2–3.
- PressureLawsAndTaggedPackets (flows, desks, tags, WAPI, Grading, Laws, entries); Parts III (§§7–9)
  and IV (§6) of that roadmap.
- ObstructionToMixingPartII §1 (actions of a stock); ObstructionToMixingPartIII §21(b), (d) (Veto,
  Goal).
- Parts I and II of this family: the items the filing lists under "Owned elsewhere".
- Mathlib (C10 lists the names).

**Not in this part.**
- *The proofs of the hypotheses of §12(c).* Their places are prose in the README (C4).
- *The proofs of the contracts and of Virtuosity.* Span and Guard are proved in Part IV §§11 and 26,
  Launch in Part V §23 and Virtuosity in Part V §27(a). These are consumers, named in prose only.
- *Fairness of boats in general.* RestrictionSpacesOfStationsPartVI states Fair as a hypothesis. This
  part only carries the three page classes in a coloured printing (§25(b)) into the boat (§26).
- *Any Riemann hypothesis or unconditional effective prime count* (C4, Risks).

### Conventions (binding on the design)

- **C1, section ids.** These open targets cite this part by its filed numbers, as read in their
  issue texts. Every id they cite exists in the filed text.

  | Citer | Filed sections cited |
  | --- | --- |
  | InterpolationAtRetainedPlacesPartIV (#41811) | §§1, 1(b), 11(a), 11(f), 15(b)–(c), 16(d), 17(a)–(c), 18(a)–(c), 19(a), 20(a)–(b), 21, 22(b), 24(a)–(e), 25(c)–(d) |
  | InterpolationAtRetainedPlacesPartV (#41812) | §§10(c), 11(a)–(c), 11(f), 12(c), 15(a), 16, 16(a), 18–19, 18(a), 19(c), 20(a)–(b), 21, 22(a)–(b), 23(b), 24–26, 24(e), 25(b), 25(d), 26(b) |
  | RestrictionToSynchronizedIntervalsPartII (#42328) | §11(f) |
  | RestrictionToSynchronizedIntervalsPartIII (#42329) | §§1, 1(b) |
  | RestrictionToSynchronizedIntervalsPartVII (#42333) | §25(b) (Scope only) |
  | RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§2, 2(b)–(c), 4, 4(a)–(c), 6, 6(d), 10, 10(a)–(c), 11, 11(b)–(f), 12 |

  Parts I and II name §§11(f) and 12(c) in their Scope.
  - *Recommended:* the minor id is the filed number, the arrangement of every triage in this family.
    Layer 1 gives 1.1–1.2, Layer 2 gives 2.3–2.10, Layer 3 gives 3.11–3.12, Layer 4 gives 4.13–4.19
    and Layer 5 gives 5.20–5.26.
  - §27 states nothing. It becomes a closing subsection, "Relation to the manuscripts", with its
    nine items (1)–(9). It is not a `### k.n` target, and no consumer cites it.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.2, 2.1–2.8, 3.1–3.2, 4.1–4.7 and
    5.1–5.7.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. Clause letters
    stay. The new clauses take primes (G1: §14′, §15(c′) and so on) or the next free letter (G2:
    §3(f)).
  - Keep as names the library words that consumers use: table, rack, Chorus, bank, gauge, chassis,
    gridMotor, Echo, links, many, pullback, hall, booth, solo, returnTo, line, play, button, channel,
    concert, strike, recital, act, home, roof, showpiece, souvenirs, Imprint, Signed, Premiere,
    Delivered, Virtuosity, core, Reach, Hears, Soft, seats, aperture, album, Timbre, Range, sing,
    shade, Curtained, Released, flicker, panel, spool, Cue, lot, run, cable, Feed, Plain, Tapped,
    axis, Starry, Span, pairzone, cartzone, Colored, Guard, boat, Launch and Hall. Rename only as C7
    says.
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and printed page. Printed pages equal page positions
    in both PDFs (I checked the running heads):
    - OAI26TSF (M2): Theorem 8.19, p. 175; §8.2.6, pp. 180–183; 15.1.1, p. 398; Theorem 15.1 and
      Definition 15.2, p. 399; 15.1.4 and Definition 15.8, p. 401; §15.2, p. 406.
    - OAI26BSD (M1): Definition 3.42 and Proposition 3.43, p. 63; Definition 3.44, p. 68.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range encloses the declarations below (report). Library names are
    written in plain type, so that the gate does not read them as pinned-library names. The
    abbreviations are the filed ones: ER = `EllipticRank`, Amb = `ER/Ambient`, Ar = `ER/Arrow`,
    Ac = `Amb/Acoustics`, Ga = `Amb/Gallery`, RC = `RankCircuits`.

    | § | Files: declarations |
    | --- | --- |
    | 1 | ER/Dense/GridOps: table, table_coord, table_eq, table_one, table_add, table_mul, table_nat, represents_iff, table_natMat, strut_table, slide_track, strut_zero, strut_sub, strut_smul |
    | 2 | Amb/Rack: Rack, Chorus, rawWire, strut, wire, bank, bank_one, bank_add, bank_mul, legal_bank, chassis, gridMotor; Amb/Gauge: gaugeLike, gauge, pairing, δ, lip; Amb/Tuning: Playhouse.mesh, mesh_finish, rebate, width_mod |
    | 3 | Ar/Chime: Du, Chime, Echo, answer, Echo.mem; Ar/Alto: mask, add, slide, square, keeps, adds, slides, squares, twice, isGraph, active |
    | 4 | Ar/Legato: Links and its laws, byMap_prod, Links.weight_epi, weight_byMap; Ar/Repeat: Links.kernel, many, kernel_many, byMap_many, weight_many, atKey_many; Ar/Subaction: Key, atKey, Stable, pullback, ker_pullback_le |
    | 5 | ER/Gate/Unwrap: convex_extra, unwrap; Ar/Broadcast: db, voice, on_rate, on_chorus, on_plain; Ar/Audition: dim_image_le, le_dim_image |
    | 6 | Ar/Hall: inscription, hall, dim_hall, ht_hall, line, dim_line; Ar/Booth: booth, solo, returnTo, solos_bijective, dim_booth |
    | 7 | Ar/Solo: gate_isGraph, play, play_active, button |
    | 8 | Ar/Genre: Genre, tune, chord; Ar/Tune: Tune, Echo, tune; Ar/Ensemble: chorus, pulse, ensemble, quartet |
    | 9 | Ar/Round: play_sum, play_square; Ar/Steps: play_post, play_pre, play_lane, play_missing; Ar/Prelude: button_id, button_mul, button_add, channel, button_lane; Ar/Curtain: play_keeps, button_keeps |
    | 10 | Ar/Concert: concert, strike, strike_lane, strike_keeps, ht_strike; Ar/Recital: recital, act, link_pick, link_poke, link_strut, ht_act, recital_active; Ar/Home: box, home, roof_top, ht_roof, dim_home, dim_roof |
    | 11 | Amb/Showpiece: ScopeLaw, Showpiece, Ready; Amb/Souvenirs: Souvenirs, traceMask, pins, pin, ear, Imprint, Signed; Amb/Premiere: Showpiece.Premiere; Amb/Delivered: Delivered |
    | 12 | Amb/Rehearsal: playhouse_veto, Virtuosity, premiere |
    | 13 | Ac/Wharf: bound, small, beat, room, wage |
    | 14 | Ac/Mortality: low_strict_sep, low_strict. Located: RC/DeskTheory/Soil (soil_palette, fresh_tag), RC/DeskTheory/Offer (Offer, Move, Offer.collection) |
    | 15 | Ac/Whisper: Rings, core, Hears, Soft; Ac/Reverb: Reach, reach_one, Reach.breadth, Reach.separate, Reach.total; Ac/Still: Reach.still |
    | 16 | Ac/CastingCall: Seat, aperture, audience, Song, audience_par, audience_rent, audience_pos; Ac/HouseQuiet: subadd, seating, Reach.quiet |
    | 17 | Ac/Tape: record, replay, record_replay, album, album_injective, album_coord, timbre_album; Ac/Sings: Timbre, Range and its laws, Timbre.cap; Ac/Timbre: sing, play and its laws, shade, shade_mono, shade_play, shade_sing |
    | 18 | Ac/Released: Scenery.Curtained, letter, Released, release, flicker, Released.flicker; Ac/Cutout: entrance, encore, shortfall, album_cap, peak |
    | 19 | Ac/Credits: curtain, Keeps.sharp, cube_sharp, card_sharp |
    | 20 | Ga/Panel: Panel, soloPanel, piPanel, ear, record, replay, strut, Sock, spool, rewind, replay_spool; Ga/Cue: Cue, masked, Panel.lot, floor, call, hear, tuner, Projects |
    | 21 | Ga/Run: Run, strings, unit, unit_pos; Ga/Cable: Path, stepIn, stepOut, here, there, width, Sock, spool, lot, cable, pull, push, both; Ga/Feed: Feed, combine, gather, projects_eval, feed_gather |
    | 22 | Ga/Readout: Plain, fresh, heardEnt, cold_heard; Ga/Listener: heard, Feed.plain, size_image |
    | 23 | Ga/Tapped: tap_pin, spool_pin, Tapped, Tapped.dim, Tapped.red, tapped_pull |
    | 24 | Ga/Span: axis, liner, sheets, Starry, Span; Ga/BoxOffice: le_dim_cable, fee_cable, le_dim_cube, free_axis; Ga/Reel: spool_void, tapped_axis, tapped_pair, pairzone_le, pairzone_dim |
    | 25 | Ga/ColorGuard: wheel, pairzone, cartzone, Colored, Guard; Ga/Wheelhouse: cart_earn, cart_print, tapped_cart, cartzone_le, cartzone_dim, cartzone_price |
    | 26 | Ga/TicketHall: boat, Launch, Hall |

  - Located for prose only: `ER/Ambient/Perform.lean` (perform) and `ER/Production.lean` (production),
    for the Scope; `RC/Analytic/Zeta/PNT.lean` (basic), the library's own prime number theorem
    (C6(a)).
  - The manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs. The filed comparisons of §27 that I checked agree with the text of
    M2 and M1 (report): one fixed Galois field (15.1.1); the boxes of side ⌈exp(nw)⌉
    (Definition 15.2); the wide-output mask as a kernel, with smaller outputs by intersection
    (Definition 15.8); the height bound under Z ≥ 6tR (15.1.4); the unramified prime, the prime
    number theorem and Chebotarev in §8.2.6; four scales (Definition 3.42); the tape as the section
    of width one (Definition 3.44).
- **C3, citations of the suppliers.**
  - *PressureLawsAndTaggedPackets* is an accepted package (roadmap pull request #7656). Cite its
    README ids, not the filed numbers that the filing uses:

    | Filed citation here | README id |
    | --- | --- |
    | PL §2 (flows, contexts, ent, the flow laws) | 1.6–1.8 |
    | PL §3 (setups, desks, H_x, e_x, ht_x, Tag) | 1.9 |
    | Tagged | 1.10 |
    | PL §4 (WAPI) | 2.1 |
    | PL §5(b) (Grading) | 2.3 |
    | PL §5 (Laws) | 2.5 |
    | PL §6(a) (entries, separation, μ, ℓ, breadth) | 2.6 |
    | PL §15(b) (the qualitative prime number theorem) | Mathlib `Chebyshev.tendsto_theta_div_atTop` (C6(a)) |

  - *The other suppliers are not designed yet.* Every triage among them keeps the filed number as
    the minor id, so filed `§k(x)` becomes `L.k(x)`, with L the layer of k:
    - HyperfiniteLengthCategories I, II, III and V keep their filed numbers and letters (their C1/G1).
    - RSS I: §§1–7 → 1, §§8–10 → 2, §§11–13 → 3, §§14–16 → 4, §§17–19 → 5 (so §13(b) = 3.13(b),
      §17(b) = 5.17(b)).
    - RSS II: §§1–6 → 1, §7 → 2, §§8–16 → 3, §§17–18 → 4, §§19–20 → 5 (so §16(a) = 3.16(a),
      §18(c) = 4.18(c), §19(a) = 5.19(a)).
    - RSS III: §§1–6 → 1, §§7–13 → 2 (so §7(b) = 2.7(b), §9(c) = 2.9(c), §12(c) = 2.12(c)).
    - RSS VI: §§1–4 and 31 stay readable (its C1); use the ids its design adopts.
    - GLR I: §§1–4 → 1, §§5–6 → 2, §§7–10 → 3, §§11–12 → 4, §§13–15 → 5 (so §13(v) = 5.13(v),
      §15(d) = 5.15(d)).
    - SAR I: §§1–6 → 1, §§7–11 → 2, §§12–15 → 3, §§16–17 → 4 (so §2(e) = 1.2(e), §15(e) = 3.15(e),
      §17(a) = 4.17(a)).
    - SFP I: §§1–7 → 1 (so §7(c) = 1.7(c)).
    - ActivationOfProjectedProductsPartII: its G1, the minor id being the filed number.
    - PL III: §§1–3 → 1, §§4–5 → 2, §§6–8 → 3, §§9–10 → 4 (so §8 = 3.8, §9(d) = 4.9(d)).
    - PL IV: §1 → 1, §§2–3 → 2, §§4–7 → 3, §§8–9 → 4, §§10–11 → 5 (so §6 = 3.6).
    - ObstructionToMixingPartII (no triage yet): §1 → 1.1 under the family scheme.
    - ObstructionToMixingPartIII: §21 → 6.21 (its C1).
    - Part I (its C1): §1 → 1.1, §4 → 1.4, §6(a) → 2.6(a), §7(b) → 2.7(b), §9(a) → 2.9(a),
      §21(a) → 6.21(a).
    - Part II (no triage yet; its filed layers): §§1–9 → 1, §§10–15 → 2, §§16–19 → 3, §§20–27 → 4,
      §§28–34 → 5 (so §19(c) = 3.19(c), §34 = 5.34).
  - The design cites the ids those READMEs carry when it writes, and rechecks each. If a supplier's
    design renumbers, a Conventions table here absorbs it.
  - I checked that every supplier id the filing cites exists in that supplier's filed text (report).
- **C4, direction of supply.**
  - The Needs lines cite only:
    - earlier sections of this part, and Parts I and II;
    - the suppliers listed under Suppliers;
    - Mathlib.
  - No Needs line cites a consumer. These stay prose:
    - Part IV §§11 and 26 (Span, Guard) and Part V §§23, 27(a) (Launch, Virtuosity), in §§12 and
      24–26;
    - the paragraph of §12 that says where each hypothesis is proved: SimultaneousArithmeticRealizationPartV
      §24(c), SimultaneousArithmeticRealization §§16(b) and 17(c), SimultaneousNearMinimizers §21 and
      GlobalAndLocalRegistersPartV §16(d);
    - the production theorem.
  - PressureLawsAndTaggedPacketsPartIII §§8 and 9(d) are Needs only of the G1 clauses.
  - EntropyAndSourceCoding 1.1 (on main) is a comparison in §16(b), with no edge.
  - The hypotheses of §12(c) stay hypotheses. With PL III §§8, 9(d), hypotheses (3) and (4) compose
    in the library to the effective prime count P(1/2), which is equivalent to the Riemann
    hypothesis. SimultaneousArithmeticRealization's triage (its G8) forbids stating that composition.
    Neither the README nor G1 says that the six hypotheses hold.
- **C5, the steps of PressureLawsAndTaggedPacketsPartIV §6 that §14 uses.** The route of §14 applies
  three items of the *route* of PL IV §6(b), not stated clauses:
  - (i) for all large t, some colour has an offer of rate (ℓ(e) − 6)e^t on the tube
    (e^(−t), e^(−t)(1 + η²)): route items (3) and the upper bound of (7);
  - (ii) an offer gives a desk y that carries x, with tags on the tube, e_y ≤ e_x, and the
    slippage bound ht_y − ht_x + d(e_x − e_y) ≤ #J·100e^(−w)/a: route item (4);
  - (iii) the bound for one entry of order 1 on a tube, wt_K·μ(tube)·e_y ≤ ht_y: route item (7).

  The library's declarations are soil_palette, Offer.collection and fresh_tag (C2, §14). PL IV's
  triage keeps the route of its §6(b) as filed. The design does one of the following, in this
  order of preference:
  1. *If PL IV's README (design #42520) states (i)–(iii) as clauses of 3.6,* cite them.
  2. *If not,* record a planned addition to PressureLawsAndTaggedPacketsPartIV 3.6 in
     `additions.json`, with supplier PressureLawsAndTaggedPacketsPartIV and statements (i)–(iii).
     Cite it on the Needs line in the form the gate accepts for planned additions.
  3. *If neither is possible,* §14 states (i)–(iii) itself as T2 clauses §14(a)–(c), with the
     library's steps. The README then says once, in prose, that PL IV §6's route uses the same steps
     inline.

  Part I's triage settles the panes and coupons of PL IV §7 the same way (its C5).
- **C6, corrections to citations and routes.**
  - (a) *The prime number theorem.* The filing cites "PressureLawsAndTaggedPackets §15(b), proved
    there". PL's README (Scope and ownership) leaves the prime number theorem to Mathlib, and the
    triages of PL and PL IV map filed §15(b) to `Chebyshev.tendsto_theta_div_atTop`.
    - The library's hypothesis PNT.Basic is W(t) − e^t = o(e^t), with W(t) the sum of log p over
      the primes p with log p ≤ t, that is θ(e^t) (the library's single_rat). It follows from
      `Chebyshev.isEquivalent_theta_id`, composed with `Real.tendsto_exp_atTop` by
      `Asymptotics.IsEquivalent.comp_tendsto`.
    - Cite these Mathlib names in §§14–15 and in G1. The library's own proof
      (`RC/Analytic/Zeta/PNT.lean`, basic) is a comparison.
  - (b) *Length categories.* The filed "HLC III §§9–17 (objects, subobjects, zones, …)" misplaces
    zones, which are HLC III §6. The other places are §11 (relations), §15 (products) and §17
    (weights). Cite each where it is used.
  - (c) *§1 and the regular representation.* The filed route cites "the regular representation
    addition in RSS I §4". That is RestrictionSpacesOfStations' planned addition A2, to
    LinearFormsInLogarithms, and it is not on main.
    - For integral A, table(A) is Mathlib's composite: `Matrix.compAlgEquiv` applied to
      A.map (`Algebra.leftMulMatrix` b), with b the kit's basis and the index L × Arch K.
    - So the identities of (a) on integral matrices are the laws of an algebra homomorphism, and the
      coordinate identity is `Algebra.leftMulMatrix_mulVec_repr`.
    - Cite these, with `LinearMap.toMatrix'` for the matrix of the composite. Cite RSS I's addition
      only if it is on main when the design writes.
    - Non-integral A acts through coeff (RSS II §3(a)), so table(A) = table(coeff A).
  - (d) *§12's Needs.* "The sections named" means exactly: ObstructionToMixingPartIII §21(b), (d);
    SimultaneousArithmeticRealization §§15(e), 16(a), 17(a); HyperfiniteLengthCategoriesPartV §2(d);
    GlobalAndLocalRegisters §15(d); and Part II §§13–15, 19(c). The proofs listed after "Where each
    hypothesis is proved" are prose (C4).
  - (e) *Part II's words.* The filing uses library names that Part II does not use: "pamphlet" (the
    program of a production, Part II §3(a)), "Airy" (Part II §6(b)'s airy), "Inked" (Part II §5's
    inked) and sound(z) (the playhouse's soundstage, Part II §8). Write Part II's words, and give
    the library names in plain type where needed.
  - (f) *§3(e)* is HLC III §12(c) for one map, and §16(b) is a citation of Part I §6(a). Each says
    so, and neither is a new target.
  - (g) *Notation.* ≲_G and ≈_G are HyperfiniteLengthCategoriesPartII §1's ≤ₐ and =ₐ at v(G), and ≺
    is its ≺. Say so once in Notation.
- **C7, names.** The filing gives one name to two objects in several places. Consumers cite clause
  ids, not variable names, so renaming is safe. The README separates them and says once which is
  which:
  - *play*: play(a) on the hall (§7) and play(A) on songs (§17(c)). Rename the second.
  - *channel*: channel(k) = byMap(lane k) (§7) and channel(a) for paths (§17(a)). Rename the second.
  - *Echo*: the rank criterion Echo(L; X, Y; …) of §3 and SimultaneousArithmeticRealization §14's
    Echo of a lyric, both in §8. Rename the first, for example to "the echo bound".
  - *slide*: slide(d) = strut(d·1) (§1(c)) and the query slide(s, t) (§3).
  - *table*: the integer table(A) (§1), signed cell tables (SAR) and the reader's table(w) (§5(b)).
  - *hall and Hall*: the object hall (§6(b)) and the record Hall of contracts (§26(c)). Rename the
    record.
  - *roof*: RestrictionSpacesOfStations §7's roof over a scale and roof = num home(v, r) (§10(c)).
  - *wheel*: Part I §13's Wheel and §25(a)'s wheel.
  - *box*: box(v) (§10(c)) and Part I §§7–8's integer boxes and Box.
  - *audience*: audience(r) (§16) and Audience (SAR §15(e), hypothesis (2) of §12(c)).
  - *pin*: pin(v, k) and pins(v, k) (§11(c)) and HyperfiniteLengthCategoriesPartIII §5's pins.
  - *Plain*: Plain(x) (§22) and the plain clause of Direct (SAR §13(e)).
  - *dial*: SimultaneousArithmeticRealization §7's dial (§§13, 15) and Part I §15's dial.
  - *solo*: the solo rack (§2), solo_j (§6(d)) and the solo panel (§20(a)).
  - *Range*: Range(w, x) (§17(b)) and the range of a map.
  - *One object, two files*: tune and chord in `Ar/Genre` and `Ar/Tune` are one construction; the
    ears of §11(c) and §20(a) are one notion.
  - *Homonyms in other roadmaps*: rack (RestrictionToSynchronizedIntervalsPartII §3), album
    (RestrictionToSynchronizedIntervals), panels, seats and cables (ObstructionToMixingPartII),
    guard (RestrictionToSynchronizedIntervalsPartIV), spans (RestrictionSpacesOfStationsPartIII §12)
    and length category (RealizationAndSimpleMindedCollections). Record them once.
- **C8, hypotheses in every clause.** The filing puts standing hypotheses at the head of sections:
  - "With z, m as in §6" (§§7–10);
  - "Under PrismAPI and OffBook, for a run" (§§24–25);
  - "Under PrismAPI and WAPI" (§§14, 19);
  - "Under WAPI" (§12).

  Every statement in the README and in `Suggested.lean` carries its hypotheses. In particular:
  - §26(a)–(b) need OffBook, and (b) needs WAPI;
  - §25(d)'s last three conclusions need Starry as well as NilSale;
  - §18(c)'s clauses on shade need PrismAPI; its definitions and its first two clauses do not.
- **C9, statuses.** Keep the filed statuses and their meaning:
  - T1: the route is complete from Mathlib, the cited sections and earlier sections;
  - T2: the statement is exact and the route names the Lean's steps.

  The statuses by section:
  - *T2:* §2(d), §14, §18(b), §19.
  - *T1 given cited:* §12 (given Part II §§13–15, 19(c)), §15 (given §14).
  - *Cited:* §16(b).
  - *Definitions:* §11, §26, and the definitions of §§2, 20–21, 24–25.
  - *T1:* everything else.
  - *Comparison only:* §27.

  The design writes the inequalities out, as the filing does for §§13 and 15. It never raises a T2
  to T1 without a complete route. My checks of §13 are in the report.
- **C10, the acceptance test.**
  - *Statable from Mathlib alone:*
    - §1(a) for a number field K, a finite L and any ℤ-basis of 𝓞 K: table, its identities, and its
      Mathlib form on integral matrices (C6(c));
    - §13, as inequalities between reals under the dial's constraints (N ≥ 10^6, n ≥ N^10000,
      n ≤ H, H^10000 ≤ 1/s, ε ≤ s^(10^6), (log 1/ε)^10000 ≤ N);
    - the count #(L × Arch K) = [K:ℚ]·#L of §16(a);
    - the prime number theorem in the form θ(e^x) − e^x = o(e^x) (C6(a)).
    - Use only Mathlib modules such as `Mathlib.NumberTheory.NumberField.Basic`,
      `Mathlib.LinearAlgebra.Matrix.ToLin`, `Mathlib.Data.Matrix.Composition`,
      `Mathlib.NumberTheory.LSeries.WeakPNT` and `Mathlib.Analysis.SpecialFunctions.Exp`, not all of
      Mathlib.
  - *Everything else* needs the `Suggested` modules of the suppliers in C3. Delivered (§11(f)) and the
    premiere theorem (§12(c)) need Part II's soundstages, playhouses and Choreography, RSS II's
    Gauges, ObstructionToMixingPartIII's Veto and Goal, SAR's Audience, Hospitality and Uniform,
    HLC V's Ready and GLR I's Delivery. If those modules are on main when the design writes,
    `Suggested.lean` imports them and states §11(f), §12(c), §14 and G1–G2. Otherwise these sections
    are recorded as not statable, as the family's other triages do.
  - No sorried data and no `set_option`. The library sets `synthInstance.maxSize` in these files,
    for example in Delivered and Rehearsal. That must not be copied.
  - Mathlib names the routes use (all checked at the pin): `LinearMap.toMatrix'`,
    `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr`, `Algebra.leftMulMatrix_injective`,
    `Matrix.compAlgEquiv`, `convexHull_min`, `ZMod.valMinAbs`, `ZMod.coe_valMinAbs`,
    `NumberField.Embeddings.card`, `ge_of_tendsto`, `Chebyshev.tendsto_theta_div_atTop`,
    `Chebyshev.isEquivalent_theta_id`, `Asymptotics.IsEquivalent.comp_tendsto`,
    `Real.tendsto_exp_atTop`.
- **C11, size and presentation.** There are twenty-six target sections with long clause lists (§§11,
  17, 18, 24, 25). To keep the README readable:
  - state the definitions of a section first, then its lettered clauses;
  - give the clauses of Signed (§11(d)), Colored (§25(b)) and the record of §26(c) as numbered lists;
  - state each comparison with M2 once, in §27, one line each, with the printed pages of C2.

## Final targets

Each filed section is a final target at the filed generality and with its filed status (C9). The
locator `filed §k(x)` is the section and clause of the filed text, and the library locators are C2's.
The statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status |
| --- | --- | --- | --- |
| T1 | §1 | (a) integer tables of a kit and their identities; (b) the transfer at station parameters, representation of mat; (c) a grid motor on tables | T1 |
| T2 | §2 | (a) racks, Chorus, wires and banks, their laws; (b) gauge(v), pairing, δ, lip; (c) chassis(v, r) and its grid motor; (d) mesh parameters, val δ ≺ 1, rolls moderate | definitions; (a)–(c) T1; (d) T2 |
| T3 | §3 | queries, reports, Echo, answer; (a)–(e) | T1 |
| T4 | §4 | (a) links; (b) repetition many(a); (c) keys, stable subobjects, pullback | T1 |
| T5 | §5 | (a) convexity of extra; (b) Direct and Voice at good worlds and the two entropy identities; (c) audits of a mill | T1 |
| T6 | §6 | (a) inscriptions; (b) the hall; (c) lines; (d) the booth | T1 |
| T7 | §7 | (a) play, button, channel; (b) the kernel bound for ready tables | T1 |
| T8 | §8 | echoes of a performance on lines and graphs | T1 |
| T9 | §9 | (a) laws of play; (b) laws of button and channel; (c) sharp masks are kept | T1 |
| T10 | §10 | (a) the concert; (b) the recital on the booth; (c) home objects and roofs | T1 |
| T11 | §11 | (a) scope laws; (b) showpieces and Ready; (c) souvenirs; (d) Imprint, Signed; (e) Premiere; (f) Delivered | definitions |
| T12 | §12 | (a) the veto at a playhouse; (b) Virtuosity; (c) the premiere theorem: the six hypotheses, Choreography and Virtuosity give Delivered | T1 given Part II §§13–15, 19(c) |
| T13 | §13 | the five dial inequalities | T1 |
| T14 | §14 | the strict entropy bound | T2 |
| T15 | §15 | (a) cores, Hears, Soft; (b) Reach and the profiles of cores; (c) the still bound | definitions; T1 given §14 |
| T16 | §16 | seats, aperture, audience; (a) counts; (b) Part I §6(a) cited; (c) the seatwise entropy bound; (d) quiet songs | (a), (c), (d) T1; (b) cited |
| T17 | §17 | (a) record, replay, album; (b) Timbre, Range and the timbre cap; (c) sing, play on songs, shade | T1 |
| T18 | §18 | (a) Curtained, letters; (b) Released and the release lemma; (c) flicker; (d) shortfall, cap and peak | (a), (c), (d) T1; (b) T2 |
| T19 | §19 | (a) the high scenery is curtained; (b) Keeps gives Sharp; (c) sharp cube and card keys | T2 |
| T20 | §20 | (a) panels and the spool isomorphism; (b) cues, lots, floors, calls, projection | definitions; T1 |
| T21 | §21 | runs, paths, Sock, spools, lots, cables; (d) feeds and their zones | definitions; T1 |
| T22 | §22 | (a) plain reads; (b) the size of images | T1 |
| T23 | §23 | (a) pins killed by spools; (b) Tapped | T1 |
| T24 | §24 | (a) axes and sheets; (b) Starry; (c) Span; (d) the cable floor and heights; (e) tapped axes and pair zones | definitions; T1 |
| T25 | §25 | (a) wheel, cartzone; (b) Colored; (c) Guard; (d) the cart price and the cart zone | definitions; T1 |
| T26 | §26 | (a) boats; (b) Launch; (c) the record of the contracts with Regatta | definitions |

The headline of this part is T12, the premiere theorem §12(c), with the target T11(f). §27 is not a
target (C1).

### General statements beside the filed ones (principle 3)

- **G1, the clauses under PrismAPI, WAPI and the prime number theorem hold without them.**
  - *Why they hold.* PrismAPI is a proposition that PressureLawsAndTaggedPacketsPartIII §8 proves.
    WAPI follows from it by §9(c), and §9(d) states that it holds. The library proves both (the
    theorems prismAPI and wapi_of_prism that PL III's filing locates), and its production theorem
    supplies them that way. The qualitative prime number theorem is Mathlib's (C6(a)).
  - *Which clauses.* The design states the unconditional form of each beside the filed one, as a
    primed clause:
    - §12(a′)–(c′): without WAPI. The six hypotheses, Choreography and Virtuosity remain.
    - §14′: without PrismAPI, WAPI or the prime number theorem. K Galois and Laws(P) remain.
    - §15(c′), §16(d′), §18(d′): without PrismAPI and WAPI. Laws of the setup remains.
    - §17(c′), §18(c′): shade and its laws without the PrismAPI argument.
    - §19′: without PrismAPI and WAPI. OffBook remains.
    - §§24′–25′: axes, Starry, Span, wheel, Colored, Guard and their clauses without PrismAPI.
      OffBook and NilSale remain where filed.
    - §26(b′)–(c′): Launch and the record of the contracts without PrismAPI and WAPI.
  - *Definitions.* For each definition made under these arguments (shade, axis, cable, Colored, boat,
    Virtuosity), the README says once that PL III §§8 and 9(d) supply the argument.
  - *Status and use.* Each primed clause is T1 from the filed clause and PL III §§8, 9(d), plus
    Mathlib for §14′. The filed forms, which the consumers cite, stay unchanged. Part I's G1 and
    RestrictionSpacesOfStations Parts IV and VI do the same.
  - *What G1 does not do.* G1 removes no hypothesis of §12(c) and composes none of them (C4).
- **G2, the graph criterion in any length category (new §3(f)).**
  - *Statement.* Let X and Y be objects of a length category at a scale (HyperfiniteLengthCategoriesPartIII
    §§4, 9), and R a relation from X to Y (§11 there). If dim R ≤ dim X ≤ dim dom R, then R is a
    graph, that is, a map X → Y.
  - *Route.* dom R ≤ ⊤ with dim X ≤ dim dom R gives dom R = ⊤ (HLC III §9(c)). Then
    dim vert R = dim R − dim dom R ≤ 0 (§11(b) there), so vert R = ⊥. §11(d) there concludes.
  - *Relation to the filed text.* Filed §3(d) is the case X = Y = V whole and R ⊆ V × V. The
    library proves only that case (Ar/Alto, isGraph). HLC III's filed text has only the elementwise
    criterion (§11(d)), and its triage states nothing like this (report). If HLC III's design states
    the criterion before this part's design, cite it there instead.
  - §3(e) needs no general form: it is HLC III §12(c) for one map (C6(f)).

No other filed statement is a special case of a more general one that the sources support:
- §§3–4 and 20 are stated for every whole object, every query, every family and every panel.
- §5 is stated for every cast, menu and mill; §13 for every dial; §16(c) for every flow with the flow
  laws; §17(b) for every range.
- *K Galois* (§§14–19) is the hypothesis of Harvest (PL 2.6). The route colours places by Frobenius
  elements, and no source gives a route for other fields. PressureLawsAndTaggedPacketsPartIV's and
  Part I's triages keep it for the same reason.
- *The integer tables (§1)* are already Mathlib's on integral matrices, for every finite free
  algebra (C6(c)). Nothing is added.
- *An internal square root of −1 (§11(f))* is part of the library's target, and M1 Proposition 3.43
  does not ask for it (§27(2)). The source states no form without it, so the filed form stays.

## Suppliers

None of these is on main. Except PressureLawsAndTaggedPackets (in `merge-order/ORDER.txt` at line
61), none is in the merge order yet. All must precede this roadmap. I checked every id below in the
supplier's filed text (report). Ids are filed numbers, to be cited as C3 says.

| Supplier (board) | What is used |
| --- | --- |
| InterpolationAtRetainedPlaces, Part I (#41808; triage `design`, board pull request #43027) | §1 (marks); §3(b) (entry); §4, §4(a)–(b) (crayons, spray); §6(a) (subarray); §7(b) (integer boxes); §9, §9(a) (profiles, Trim); §21(a) (orePi) |
| InterpolationAtRetainedPlacesPartII (#41809, claimed) | §1(a)–(c) (views, soundstages, params, rolls); §2(a) (sceneries); §3(c) (productions); §5(b) (performances); §6(a)–(c) (pads, airy, padWire, rawWire, pick, poke, strut); §7(b)–(c) (contexts, rate(full) = 2·volume, Sharp); §8 (playhouses); §9 (Canopy); §§13–15 (premises, booking, provisions); §16(a)–(b) (letters, walks); §17 (flyers, Print, Fit); §19(c) (Choreography); §§28–30, 30(b) (OffBook, adverts, units); §§32–34 (NilSale, cards, cubes, carts, keys) |
| HyperfiniteLengthCategories (design #42849) | §§4–6 (internal types, ★, transfer, internal maps); §12 (packing) |
| HyperfiniteLengthCategoriesPartII (design #42868) | §1 (≼, ≤ₐ, =ₐ); §2, §2(d) (scales, moderate, tiny); §6 (R_G, res, val); §12 (residue sums); §14 (Ej_j, EjS_j) |
| HyperfiniteLengthCategoriesPartIII (design #42875) | §§4, 6 (length categories, zones); §9, §9(c); §11, §11(b), (d); §12, §12(c); §13, §13(a)–(b); §15; §17 |
| HyperfiniteLengthCategoriesPartV (design #42890) | §2(d) (Ready) |
| RestrictionSpacesOfStations (design #42910) | §1; §4 (kits); §6 (stamps); §7 (station parameters); §13, §13(b)–(c) (whole objects, byMap); §17, §17(a)–(b) (reduction data, gauges); §18 (reductions) |
| RestrictionSpacesOfStationsPartII (design #42933) | §§1–3, §3(a) (widths, mat, OK, coordinates, act); §4 (chassis, sheets); §7 (printings); §§8–9 (SectionPage, ColdPage); §13 (MM); §16(a) (Pages); §18(c) (Gauges); §19, §19(a) (plus slots, PlusPage) |
| RestrictionSpacesOfStationsPartIII (design #42932) | §7, §7(a)–(c) (grids, scope, grid actions); §8 (column masks); §9, §9(c) (quotes, clients, carts, Sale); §12, §12(a), (c) (mesh parameters, Watered) |
| RestrictionSpacesOfStationsPartVI (design #42956) | §1 (boats); §2 (Fair); §4 (Regatta); §31 (Regatta holds; prose in §26(c)) |
| GlobalAndLocalRegisters (design #42955) | §5, §5(d) (inputs); §6, §6(d) (good worlds); §7 (registers); §9, §9(a) (bundles, projection); §10 (readers); §13, §13(i), (iv), (v) (the mill); §15(a), (d) (yields, deliveries) |
| SimultaneousArithmeticRealization (design #42823) | §§1–2, §2(a), (c), (e) (stocks, tables, scalars, Square, Ready); §§7–10, §10(a) (dials, stages, theaters, masses); §§12–14, §13(a)–(c), (e), §14(a)–(b) (scripts, casts, lyrics, Echo); §15, §15(a), (c), (e) (Voice, extra, Audience); §16(a) (Hospitality); §17(a) (Uniform) |
| SimultaneousFeasibilityOfPrices (design #42751) | §7, §7(b)–(c) (Blanket, Prices) |
| ActivationOfProjectedProductsPartII (design #42698) | §2, §2(b)–(c) (sector types on stations); §3, §3(d) (copying and capacity) |
| PressureLawsAndTaggedPackets (accepted package, roadmap pull request #7656) | 1.6–1.8, 1.9, 1.10, 2.1, 2.3, 2.5, 2.6 (C3) |
| PressureLawsAndTaggedPacketsPartIII (design #42514) | §7 (PrismAPI); §8 and §9(c)–(d) (for G1) |
| PressureLawsAndTaggedPacketsPartIV (design #42520) | §6 and its route items (3), (4), (7) (C5) |
| ObstructionToMixingPartII (#41707, claimed) | §1 (actions of a stock) |
| ObstructionToMixingPartIII (triage `part-ii` on the board's main; #41708) | §21(b) (Veto), §21(d) (Goal) |

- **On main:** EntropyAndSourceCoding 1.1, a comparison in §16(b), with no edge.
- **Mathlib:** the names of C10.

**Prose only (C4):** Part IV §§11, 26; Part V §§23, 27(a); SimultaneousArithmeticRealizationPartV
§24(c); SimultaneousArithmeticRealization §§16(b), 17(c); SimultaneousNearMinimizers §21;
GlobalAndLocalRegistersPartV §16(d); the production theorem.

**Additions.** The filing asks no supplier for an addition. C5 may record one, to
PressureLawsAndTaggedPacketsPartIV 3.6, only if that design does not state the three steps.
C6(c) replaces the filed reliance on RSS I's planned addition A2 with existing Mathlib
declarations.

**Cycles.** None.
- No supplier cites this part on a Needs line. The supplier triages that name it (RSS I–III, RSS VI,
  SAR, APP-II, GLR V, SAR V, SNM, PL IV) list it as a consumer.
- Part II cites §12(c) only in its Scope (checked: no Needs line of #41809 cites Part III).

**Merge order:** after every supplier above, and before InterpolationAtRetainedPlacesPartIV–V and
RestrictionToSynchronizedIntervals Parts II, III, VII and VIII.

## Consumers

These open targets cite this part. I read their issue texts (data). The ids they cite are in C1,
and every id exists in the filed text with the meaning the filing gives it.
- **InterpolationAtRetainedPlacesPartIV** (#41811). It proves Span and Guard (§§24(c), 25(c)). It
  uses the tables (§1), the scope laws (§11(a)), the mortality bounds (§§15–19), panels and runs
  (§§20–21), the image law (§22(b)) and the cable floors (§§24–25).
- **InterpolationAtRetainedPlacesPartV** (#41812). It proves Launch (§26(b)) and Virtuosity (§12(b)).
  Its headline applies the premiere theorem (§12(c)) to obtain Delivered (§11(f)).
- **RestrictionToSynchronizedIntervalsPartII** (#42328) names Delivered (§11(f)) in its production
  chain.
- **RestrictionToSynchronizedIntervalsPartIII** (#42329) uses table(natMat d) = d·1 (§1(b)).
- **RestrictionToSynchronizedIntervalsPartVII** (#42333) names the colouring of §25(b) in its Scope.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334) uses racks, gauges and chassis (§2), links,
  repetition and pullback (§4), the booth (§6(d)), the concert, recital and roofs (§10), showpieces,
  souvenirs, Signed and Premiere (§11) and the premiere (§12).

Through Part V, the family's headline is used in the collection's production theorem. The end goals
of the filed "why" use that theorem: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
TateShafarevichFiniteness. They are named only.

**Not consumers:** VerticalFluxReduction II–III cite Part I §§20–21 of this family, not this part.
RestrictionToSynchronizedIntervals I names Part IV §23(b) as a homonym only.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`.
  - Licence: Apache-2.0, class author-page, certified in `sources.toml`. Same key and file as Parts I
    and II and the RestrictionSpacesOfStations family.
  - Locators: as in C2. A comparison only.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, same edition and repository. Licence as above. Locators: as in C2 (§§2 and 27).
- **OAI26lib**. The formal library in the same repository, `lean/OAI`, at commit 25d68c0.
  - Licence: Apache-2.0, class author-page, certified.
  - Keyed by `EllipticRank/Ambient/Delivered.lean`. The other 56 restated files of C2 and the five
    located ones were read at the same commit through the sources service (`DeskTheory/Soil.lean`
    through its blob page).
  - Cite by file and declaration name.
- No other book or paper is cited. The filing writes all routes. Nothing is missing, and
  `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet designed.**
  - Of the nineteen supplier roadmaps, only PressureLawsAndTaggedPackets is a package.
  - Part I is a submitted triage, and Part II and ObstructionToMixingPartII have no triage yet.
  - The ids of C3 are the ids the supplier triages prescribe. A design that renumbers, or states a
    clause in another form, breaks a citation here. The design rechecks every id against the README
    it cites.
  - The section check cannot resolve a supplier that is not yet a pull request. So the package gate
    waits on the suppliers, or the design cites them as the board's practice requires.
- **R2. PL IV §6's route steps** (C5). If PressureLawsAndTaggedPacketsPartIV's design keeps them
  inline and refuses the addition, §14 must state them itself as T2 clauses. That is more text, but
  no mathematics is missing.
- **R3. A small acceptance test.** Only §1(a), §13, §16(a)'s count and the prime number theorem form
  are statable from Mathlib alone (C10). The target and the premiere theorem wait for six supplier
  modules and Part II.
- **R4. The hypotheses of the headline.**
  - Hypothesis (4) comes from SimultaneousArithmeticRealization §17(c). Its route ends in the
    effective prime count P(1/2), which is equivalent to the Riemann hypothesis.
  - The library composes the hypotheses with no assumption. These are machine-written, unrefereed
    claims.
  - This part asserts none of them, and neither does the README (C4, SAR's G8). §12(c) is a
    conditional theorem, and the README says so where it states it.
- **R5. T2 statements rest on the library.** §2(d), §14, §18(b) and §19 have routes that name the
  Lean's steps without writing every inequality. The sources are machine-written and unrefereed. The
  design must not present T2 as T1 (C9).
- **R6. Size and names.**
  - There are twenty-six target sections, more than a hundred clauses, and G1 adds about a dozen
    primed clauses.
  - Many words collide inside the filing or with other roadmaps (C7). Without C7's renamings, the
    README would be ambiguous where they meet.
  - The design may split long sections (§§11, 17, 18, 24, 25) into several ids under one filed
    number, and must keep the filed numbers.
- **R7. G2's owner.** If HyperfiniteLengthCategoriesPartIII's design states the graph criterion
  first, G2 becomes a citation. Otherwise it is owned here, which is unusual for a general fact
  about length categories. The design says so in §3's Classification line.
