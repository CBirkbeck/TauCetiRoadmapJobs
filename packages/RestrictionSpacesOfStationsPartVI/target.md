Verdict: part-ii
Name: RestrictionSpacesOfStationsPartVI
Base: RestrictionSpacesOfStations
Owner: none

# Restriction spaces of stations, Part VI: fair boats; colours, stages, marks and paints; drawing arrows from pens; the hot operations of a station; the pages on a fair boat

Filed as board issue #41565. The filed text (`packages/RestrictionSpacesOfStationsPartVI/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C10 and the general statements G1–G3 below. The report
(`reports/TARGET-RestrictionSpacesOfStationsPartVI.md`) records the searches and the checks of the
filed mathematics.

The most important items:
- **C1.** Five open targets cite this part by its filed numbers: §§1, 2 (with the numbered fields
  (1)–(20) of the fairness hypothesis), 3, 4 and 31. The numbers stay readable.
- **G1.** The plus page is a field of the fairness hypothesis that no route uses. The design states
  Layers 2–5 and the headline without it, beside the filed forms.
- **G2.** PrismAPI is a proposition that PressureLawsAndTaggedPacketsPartIII §8 proves. The headline
  is a final target also in its unconditional form.

## Scope

This is Part VI, the last part, of the six-part family whose Part I is RestrictionSpacesOfStations:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | RestrictionSpacesOfStations | triage `design`; design #42910, available |
| II | RestrictionSpacesOfStationsPartII | triage `part-ii` on the board's main (#42924) |
| III | RestrictionSpacesOfStationsPartIII | triage `part-ii` on the board's main (#42925) |
| IV | RestrictionSpacesOfStationsPartIV | target #41563, triage `part-ii` submitted |
| V | RestrictionSpacesOfStationsPartV | target #41564, claimed, no triage file yet |
| VI | this roadmap | target #41565 |

**Why `part-ii`.** The filing names itself Part VI of that family and continues it in the same
direction. Parts I–V build station parameters and bars, the plates and their nine pages, the
consequences of the pages, lattices in a prism ring, and lands, volumes and berths. This part puts
them together: on a fair boat it builds the twenty hot operations of a station and proves the seven
pages that the boat does not carry, the gauge law and the air page. It rests on Parts I–V, and no
part of the family cites it as a supplier. By the board's convention for later parts of a family,
Part I is the Base, as for Parts II–IV.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board, with main and the open roadmap pull requests, and
with the pinned Mathlib and Tau Ceti (report, "Searches"). Nobody else states these objects.

- *InterpolationAtRetainedPlaces I–V* (#41808–#41812) cite this part by §§1–4 and 31 (Consumers).
  Part V §23 there *proves* Fair(z) for the boat of every coloured printing of a run, with the
  twenty fields by their filed numbers. §27(c) there applies the headline. These are an instance
  and a use, not a second owner. Its §§20–22 build the filters on pixels (sonar, deep), and its
  §23 takes germ(p, o) = deep(p, o).
- *RestrictionToSynchronizedIntervalsPartVII* (#42333) proves the nine pages for rebased plates.
  Those are other plates with another route. Both are instances of Part II's classes.
- *RestrictionSpacesOfStationsPartV* restates `Basin/Basin.lean`, which is another file of the same
  folder (pulses playing a time, bow grids). It owns every object of the filed Owned line.
  RestrictionSpacesOfStations Parts I–IV mention this part only in their Scopes.
- *Homonyms, other objects with the same words* (C5):
  - the dyes, hues, marks and paints of InterpolationAtRetainedPlaces I (marks on worlds, O_K-valued
    dyes, paints into registers);
  - the stages of PressureLawsAndTaggedPacketsPartV;
  - the theaters of SimultaneousArithmeticRealization I;
  - the stencil of RestrictionToSynchronizedIntervalsPartVIII and the press of
    GlobalAndLocalRegistersPartV;
  - the numerical stencils and the fishtails of roadmaps on main.
- *Libraries.* Neither pinned library has fair boats, colours along a germ, stages, marks or the hot
  operations. Mathlib supplies filters, and the module forms of G3 are not in Mathlib (report).

**What this part owns.** It has the five filed layers, in the filed order, which the dependencies
force: §§5–11 use §2, §§12–16 use §§5–11, the operations of §§17–23 use the calculus and the stages,
and §§24–31 use the operations. A scan of the filed text finds no citation of a later section except
the pointer "proved in §31" of §4 (report). Each layer is named by its mathematics:

- **Layer 1, fair boats and the statement (filed §§1–4).**
  - Pixels, buoyant data (hot zones master(p), hot(X), hotPair(X) and the filter germ(p, o)) and
    boats (§1).
  - The fairness hypothesis Fair(z), with three pages and twenty fields, and its consequences
    (a)–(c) (§2).
  - Hoisting a printing (§3).
  - The statement Regatta (§4).
- **Layer 2, colours, stages, marks, paints and drawing (filed §§5–11).**
  - Dyes, hues and tints (§5).
  - Stages, fits and models, and the theater of two lands (§6).
  - Marks and tiles (§7).
  - Images, rolls and tightening (§8).
  - Paints and plots (§9).
  - The first projection of a paired hot zone (§10).
  - Drawing an arrow from a pen, and render (§11).
- **Layer 3, bars, splittings and sections as stages (filed §§12–16).**
  - Bisection, flooding, and two facts of linear algebra (§12).
  - Regular radial splittings (Rainbow) (§13).
  - Sections as stages (§14).
  - Digit maps: the digit cut snip and the arc lunar (§15).
  - Tides and flooded arcs (§16).
- **Layer 4, the hot operations (filed §§17–23).**
  - Hulls and sails (§17).
  - Carries, uprights and powers (§18).
  - Launches (§19).
  - Baskets and drains (§20).
  - The radar (§21).
  - The node: glass, sights and shine (§22).
  - The stencil and the pressed boat (§23).
- **Layer 5, the pages hold (filed §§24–31).**
  - Free hulls, changes and powers (§24).
  - FlightPage and HotPage (§25), TrayPage (§26), levels and DigitPage (§27), MaskPage, the air
    and EdgePage (§28), LensPage (§29), and the gauge law (§30).
  - The headline (§31).

**Headline.** Regatta (§4, proved in §31). For every boat z with Fair(z), the printing stencil(z)
gives hoisted plates press(z) = hoist(z, stencil(z)) such that:
- the nine pages hold (Part II §16(a));
- the gauge law holds (Part II §18(c));
- the air carry₂ satisfies the air page (Part II §19(c)).

It is stated under the class argument PrismAPI (PressureLawsAndTaggedPacketsPartIII §7). G1 and G2
add the forms without the plus page and without the class argument.

**Imported by name and section, never restated.** These are the filed Owned line, at the suppliers'
filed ids (C3):
- *RestrictionSpacesOfStations (Part I)*: rolls, roll images and preimages (§8), free bars and
  Nakayama (§§9–10), projectors and radial views (§11), reductions red_p (§§17–18).
- *Part II*: all of it, in particular plates and printings (§7), the nine pages (§§8–16), tails
  (§17), the gauge law (§18), plus slots and air (§19), and drips and mounts (§20).
- *Part III*: section maps (§3(a), (d)) and evaluation above the critical width (§5(a), (d)).
- *Part IV*: the focus of a forking pair and the Chinese remainder selector (§7), and one
  realisation at two shifts (§19(c)).
- *Part V*: every name of the filed Owned line (§§1–20).
- *HyperfiniteLengthCategories I–III* (HLC I–III).
- *PressureLawsAndTaggedPacketsPartIII* (PL III): §7 (PrismAPI) and §8 (its proof, for G2).
- *Mathlib*: filters.

**Not in this part, as filed.**
- *The proof of Fair(z) for any boat.* InterpolationAtRetainedPlacesPartV §23 proves it for the
  boats the collection builds (library `EllipticRank/Ambient/Lighthouse/CastOff.lean`, declaration fair).
  Here it is named in prose only (C4).
- *M2 Theorem 16.10 (M1 Theorem 3.34).* It derives the degree and specialisation rules from the
  module hypotheses and has no counterpart here. The filed §4 says so.
- *PrismAPI and its proof* (PL III §§7–8). PrismAPI is a class argument throughout. G2 uses §8.
- *The roadmaps that consume the headline*: InterpolationAtRetainedPlaces I–V, and through them the
  end goals RankAndOrderOfVanishing (§§5.3, 6.1, cited in the filed "why"),
  TateShafarevichFiniteness and ZerosOfEllipticLFunctions.

### Conventions (binding on the design)

- **C1, section ids.** Five open targets cite this part by its filed numbers (Consumers):
  §§1, 2, 3, 4 and 31, and InterpolationAtRetainedPlacesPartV §23 cites the fields (1)–(20) of §2
  by number. The design keeps them all.
  - *Recommended:* the minor id is the filed number. Layer 1 gives 1.1–1.4, Layer 2 gives 2.5–2.11,
    Layer 3 gives 3.12–3.16, Layer 4 gives 4.17–4.23 and Layer 5 gives 5.24–5.31.
  - The fields of §2 keep their numbers (1)–(20) and its consequences their letters (a)–(c).
  - *If a check refuses ids that are not contiguous:* use 1.1–1.4, 2.1–2.7, 3.1–3.5, 4.1–4.7 and
    5.1–5.8. The Conventions then carry one table from every filed `§k(x)` to its place.
  - This is the arrangement of the family's other triages (Part I C1, Part II C1, Part III G1,
    Part IV C1).
  - New clauses take the next free letter of their section, so the filed statement of §4 and §31
    becomes (a). G1 adds §2(d) and §§4(b), 31(b); G2 adds §31(c); G3 adds §12(f)–(g).
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and printed page, never by the lines of
    `build/main.tex` that the filing gives. Printed pages equal page positions in both PDFs (I
    checked the running heads). The locators are in `sources.toml`:
    - OAI26TSF (M2): Theorem 15.1, p. 399 (the filed "why"); §15.1.5, p. 402 (§2);
      Example 16.7, p. 439 (§22); 16.1.5 with Definition 16.8, and 16.1.6, p. 440 (§§1, 4, 17,
      20); Theorem 16.10, p. 441 (§4); Definition 16.11, p. 442 (§4).
    - OAI26BSD (M1): Theorem 3.34, p. 53 (§4).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range encloses the declarations below (report). Library names are
    written in plain type, so that the gate does not read them as pinned-library names.
    Abbreviations: `Basin` = `lean/OAI/NumberTheory/EllipticRank/Ambient/Basin`, `Rect` =
    `lean/OAI/NumberTheory/RankCircuits/Rectangle`.

    | § | Files: declarations |
    | --- | --- |
    | 1 | Basin/Boat: Chassis.Bit, Pixel, Buoyant, Boat, master, hot, hotPair, germ |
    | 2 | Basin/Fair: Fair (fields sharp_eq, space, unit_pos, dim_strip, under, hot_le, hotPair_le, dim_hot, dim_hotPair, hot_sea, hot_earth, color_iff, pair_color_iff, color_add, hot_roll, clears, color_track, color_prune, monochrome, duplex = (1)–(20)), color_zero, color_sub, hot_mono, hot_inf, gap_hot |
    | 3–4 | Basin/Hoist: stitch, hoist, hoist_sections, hoist_cold, hoist_plus; Basin/Regatta: Regatta |
    | 5–7 | Engine/Dye: Dye, dyeHot, Rod.paint, Hue, Tint and their laws; Engine/Stage: Stage, obj, sub, quo, Fits, Model, theater, theater_model; Engine/Marks: Marks, tile, marks_top, marks_bot, leak, sup |
    | 8–9 | Engine/MarksRoll; Deck/Tight (Model.tighten); Deck/Bars; Engine/Paints: Paints and its laws; Engine/Prune (Paints.prunes); Deck/Sign (subMap, quoMap); Deck/Bow (range_dim); Vessel/Plot: Plot and its laws |
    | 10–11 | Engine/Project: left, right, proj_ker, project; Engine/Draw: scrHot, CanDraw, draw, render, paints_render; Lens/Joint (CanDraw.plot) |
    | 12–13 | Vessel/Bisect, Vessel/Fill (flood), Vessel/Tide (tide_cost), Lens/Rendezvous (paired_range); Deck/Bow (bow laws), Deck/Rainbow (Rainbow, on, slice) |
    | 14–16 | Deck/Sheet (stage₂, stageFilm, stageY), Deck/Spool, Vessel/Port (fits_sea); Deck/Sign (sign_iy₂, sign_iy), Deck/Cut (exposeDigit, snip), Deck/Arc (lunar); Vessel/Tide (tide), Vessel/Inlet (floodArc) |
    | 17–19 | Vessel/Hull (bowtop, stern, baseboard, hull₂, hull), Vessel/Course (sail₂, sail, clipHull, clipHull₂); Vessel/Carry (carry, upright, rowPower, upright₂), Vessel/Curtain, Mail/Prepaid (Prepaid), Mail/Double (carry₂); Vessel/Port (launch₂, launch), Vessel/Wide, Mail/Light (launch₂_kernel) |
    | 20–23 | Vessel/Hoist (rewind, winch, the safety structure Hoist), Vessel/Basket (basket, drain), Vessel/Lift, Mail/Double (carry_drain); Vessel/Radar (radar); Lens/Glass, Sight, Shrink, Joint, Shine (glass, refract, sightLo, sightHi, shrinkGlass, duet, shine); Install/Casting (stencil, press) |
    | 24–28 | Vessel/Hold, Vessel/Wake, Lens/Spark; Install/Flight (flights, heat); Install/Trays (trays), Mail/Light; Vessel/WakeDigit (levelSlot, levelArc), Install/Digits (digits); Mail/Spill (spill_graph, spill_graph₂), Mail/Light (aux), Install/Masks (masks, air, wind, edges) |
    | 29–31 | Lens/Kernel, Lens/Rendezvous, Install/Polish (lenses, gauges); Compass/True (trueGlass), Compass/Sword (fishtail); Install/Bind (fitted, regatta) |

  - Located for prose only: `EllipticRank/Ambient/Lighthouse/CastOff.lean` (fair, the instance of
    Fair proved by InterpolationAtRetainedPlacesPartV §23); `EllipticRank/Production.lean` and
    `EllipticRank/Main.lean`, `EllipticRank/Ambient/Perform.lean` and `RankCircuits/Arithmetic.lean`
    (the filed "why"); `RankCircuits/Spindle/Prism.lean` (prismAPI, PL III §8's term, for G2).
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs. Every filed comparison with M1 and M2 that I checked against the
    text agrees (report).
- **C3, citations of the suppliers.**
  - Parts I–IV, HLC I–III and PL III keep their filed ids as their minor ids (Part I C1, Part II
    C1, Part III G1, Part IV C1, HLC III C1, HLC II G1, PL III G1; PL III's §7 is 3.7 and §8 is 3.8).
    The design cites the ids those READMEs carry and rechecks each one when it writes.
  - *Part V has no triage yet.* Every Part V id this part cites exists in Part V's filed text
    (board issue #41564; list under Suppliers). If Part V's design renumbers, a Conventions table
    absorbs it.
  - The filing writes the Part V names (chips, lands, Fl, O^L, rods, pens, winds, berths, notes,
    polaris, trim) without restating them. The README does the same and cites Part V's sections on
    the Needs lines.
- **C4, direction of supply.**
  - The Needs lines cite only earlier sections of this part, Parts I–V, HLC I–III, PL III §§7–8 and
    Mathlib.
  - No Needs line cites a consumer. InterpolationAtRetainedPlacesPartV §23 (the proof of fairness)
    and §27(c), the library file CastOff, and the end goals of the filed "why"
    (RankAndOrderOfVanishing §§5.3, 6.1) stay prose in the Scope or a Source line.
  - The manuscripts and Mathlib `LinearMap.range_prod_le` and `LinearMap.range_prod_eq` (named in
    §12's Classification) are comparisons.
- **C5, names.** The filing uses one letter or word for two objects in several places. Left as
  filed, clauses where both meet would be ambiguous. Consumers cite clause ids, not variable names,
  so renaming is safe. The README separates them and says once which is which:
  - *L*: the lane type (the exponent of O^L, the twin L ⊔ L) and land variables named L, as in
    [K, L], §10(b) ("L ⊓ O^L") and §16(b). Write the lane type as Part V's README does and keep L
    for lands, or rename the land variables.
  - *B*: B = res(bar); the berth B_s(a) (Part V §10); the subobject B of §8(a); the local family B
    of §18(b). Rename the subobject and the family.
  - *U*: the wind U^d, U^(i) (gusts and strokes, Part V §8) and subobject variables U (§§7–9, 12,
    20, 22). Rename the subobjects.
  - *p*: the internal prime and the map p = slice(P(a), l, r) in §13(c)'s route. Rename the map.
  - *d*: pulses d; the density parameter d of Rainbow (§13) and of lunar (§15(c)); d ∈ R in §16(a);
    the scale d of Part II §1. Rename the parameters.
  - *q, res, slice*: as Part II's C6 (the spare exponent q of Seat q against the distinguished prime
    z.q in §20; the cold restriction res among the operations of §§3 and 23; the projection slice(x,
    p) of §20(d) against slice(P, l, r) of Part I §11).
  - *hoist and Hoist*: hoist(z, h) of §3 against the library's structure Hoist of
    `Vessel/Hoist.lean`, which is the safety of the winch in §20. Call the second "the winch is
    safe", as filed.
  - *Homonyms in other roadmaps*: dye, hue, mark and paint (InterpolationAtRetainedPlaces I); stage
    (PressureLawsAndTaggedPacketsPartV); theater (SimultaneousArithmeticRealization I); stencil
    (RestrictionToSynchronizedIntervalsPartVIII); press (GlobalAndLocalRegistersPartV). Record
    them once.
- **C6, hypotheses in every clause.** The filing puts standing hypotheses at the head of layers
  ("From §6 on, Fair(z) holds"; "p is in the menu and s live"). Every statement in the README and in
  `Suggested.lean` carries its hypotheses: Fair⁰(z) (G1), p in the menu, s live, valid modes,
  widths. In particular, a bulleted clause repeats the hypothesis of its sentence. Two small fixes:
  - §2(a): the second clause holds *eventually along germ(p, o)*, like the first (the library's
    color_sub). Write "eventually" in both.
  - §2(b) and §5(b) need Fl ≤ X (resp. Fl ≤ L) in each clause, as filed. Keep them.
- **C7, statuses.** Keep the filed statuses.
  - T1 means the route is complete from Mathlib, the cited sections and earlier sections. These are
    T1: §§2(a)–(c), 3, 5(a)–(b), 6(a)–(c), 7(a)–(c), 8(a)–(c), 9(a)–(d), 10(a)–(b), 11, 12(a)–(e),
    13(a)–(c), 14(a) and 23. These are T1 given cited clauses: §16(a) given §15(c); §17(c) given
    (a) and (b); §19(c) given (a); §24(c) given §§8(b), 9(b), 18(c); §31 given §§3, 25–30.
  - The rest is T2: the statement is exact, and the route names the Lean's steps.
  - The design writes the inequalities among scales out, as the filing does for T1. It never raises a
    T2 to T1 without a complete route.
  - Triage checked the T1 routes of §§2(a)–(c), 5(b), 6(b)–(c), 7(a)–(c), 8(a)–(c), 9(a)–(b),
    10(a)–(b), 11(a), 12(a)–(e) and §31's assembly (report, "Checks").
- **C8, the twenty fields stay hypotheses.** §2 is a class. Its twenty fields are hypotheses of the
  headline that no part of the family proves: the two volume clauses (8)–(9) are where lattice
  lengths become dimensions, and the colour clauses (12)–(20) tie hot pins to Part V's lands. The
  README says so in §2 and in Risks, names InterpolationAtRetainedPlacesPartV §23 as the place
  where they are proved for the collection's boats (prose, C4), and never presents §31 as
  unconditional in Fair.
- **C9, the acceptance test.**
  - Statable from Mathlib alone at the pins: G3.
  - The definitions of §5 use only a filter and pointwise abelian groups. The design may state
    them, and §5(a), over an arbitrary filter, which makes §5(a) statable from Mathlib (`Filter`,
    `Filter.Eventually`, `AddSubgroup`).
  - Everything else needs the `Suggested` modules of HLC I–III, Parts I–V and PL III. If they are on
    main when the design writes, `Suggested.lean` imports them and states the headline (§4) with G1
    and G2. Otherwise these sections are recorded as not statable, as the triages of Parts I–IV do.
  - No sorried data and no `set_option`. The library sets `synthInstance.maxSize` in these files,
    and that must not be copied.
- **C10, size.** There are thirty-one sections, twenty fields, twenty hot operations, seven pages
  proved clause by clause, and Layer 5's routes. To keep the README readable:
  - state §2 as one class with its numbered fields;
  - list the operations of §23 as one table (printing field, operation, section);
  - give each page's route as a table from its clauses to the sections that prove them, as filed;
  - state the comparisons with M1 and M2 once per section.

## Final targets

Each filed section is a final target at the filed generality (with G1's weaker hypothesis, which
contains the filed one) and with its filed status. The locator `filed §k(x)` is the section and
clause of the filed text. Library locators are the files and declarations of C2 at commit 25d68c0.
The statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status |
| --- | --- | --- | --- |
| T1 | §1 | pixels at (p, o); buoyant data (master, hot, hotPair, germ); boats | definitions |
| T2 | §2 | Fair(z): three pages and fields (1)–(20); consequences (a) the colours of 0 and of differences, (b) monotonicity and meets of hot zones, (c) dimension gaps as volumes | definition; (a)–(c) T1 |
| T3 | §3 | stitch and hoist; the section, cold and plus pages pass to hoist(z, h) | definitions; T1 |
| T4 | §4 | the statement Regatta | definition, proved in §31 |
| T5 | §5(a)–(b) | dyes, dyeHot, paints; Hue and Tint and their calculus; colours of hot pins under Fair | definitions; T1 |
| T6 | §6(a)–(c) | stages, obj, sub, quo; fits and models; theater(K, L) models [K, L]; the criterion for a model; dimension as volume | definitions; T1 |
| T7 | §7(a)–(c) | marks and tiles; uniqueness and meets of marks; marks in sub- and quotient stages; dimension, leakage and joins of marks | definitions; T1 |
| T8 | §8(a)–(c) | images of marks under a pen; rolls and roll images of marks; tightening | T1 |
| T9 | §9(a)–(d) | paints and plots; kernels, preimages, images and ranges of painting maps; prunes; the plot calculus | definitions; T1 |
| T10 | §10(a)–(b) | left, right; kernel and image of the first projection of hotPair(X) | definitions; T1 |
| T11 | §11(a)–(b) | scr(P, r), CanDraw; the draw of a pen is a plot; render | definitions; T1 |
| T12 | §12(a)–(e) | bisection (free bars from models), nilpotence of rolls on models, flooding (onto), and the two linear facts (d), (e) in a length category | T1 |
| T13 | §13(a)–(c) | Rainbow; ranks of its maps; it is a radial view; its slices | definition; T1 |
| T14 | §14(a)–(c) | stage₂, stageFilm, stageY; their fits and models | definitions; (a) T1; (b), (c) T2 |
| T15 | §15(a)–(c) | exposeDigit, snip, lunar; paints of vy₂, vy; the digit laws, arcs as Rainbows, freeness, shifts, commutations | definitions; T2 |
| T16 | §16(a)–(b) | tides; flooded arcs are onto | (a) T1 given §15(c); (b) T2 |
| T17 | §17(a)–(c) | bowtop, stern, baseboard; hull₂, hull; sail₂, sail, clipHull, clipHull₂; models, plots, the clip laws | definitions; (a), (b) T2; (c) T1 given (a), (b) |
| T18 | §18(a)–(e) | carry, upright, rowPower, upright₂, carry₂; Prepaid; their plots and laws | definitions; T2 |
| T19 | §19(a)–(c) | launch₂, launch; plots and commutations; onto for wide widths; reduced kernels of ev lie in ker launch₂ | definitions; (a), (b) T2; (c) T1 given (a) |
| T20 | §20(a)–(d) | rewind, winch, safety; basket and drain; volumes, marks and dimension of the basket; drain onto with kernel; the six mounts | definitions; T2 |
| T21 | §21(a)–(b) | radar; Rainbow on hull; commutation with clips and carries | definition; T2 |
| T22 | §22(a)–(e) | rimLens, ovalLens, keelLens, glass, deckPair; refract, sightLo, sightHi, shrinkGlass, duet, shine; dimension, kernels, shrinking, shine, the fibre square | definitions; T2 |
| T23 | §23 | stencil(z) and press(z) = hoist(z, stencil(z)); Flies and the derived operations | definitions; T1 |
| T24 | §24(a)–(d) | free hulls; ranges of changes; rowPower against roll images; ranges of powers | (a), (b), (d) T2; (c) T1 given cited |
| T25 | §25 | FlightPage and HotPage of press(z) | T2 |
| T26 | §26 | TrayPage of press(z) | T2 |
| T27 | §27(a)–(d) | levelSlot, levelArc; their marks and comparisons; DigitPage of press(z) | definitions; T2 |
| T28 | §28(a)–(c) | images of masks in graphs of carries; onMiddle of reduced kernels at plus slots; MaskPage, AirPage of the air carry₂, EdgePage | T2 |
| T29 | §29 | LensPage of press(z) | T2 |
| T30 | §30(a)–(c) | trueGlass and fishtail; the gauge inclusion; Gauges(press z) | definitions; T2 |
| T31 | §31 | Regatta holds, by stencil(z) | T1 given §§3, 25–30 |

The design keeps every filed comparison with M1 and M2 (C2) and every filed Classification line:
- §12(d)–(e) are linear algebra in a length category, and (e) makes the range of ⟨f, g⟩ the fibre
  product of a and b;
- §2 has no counterpart of M2 §15.1.5's equality of kernels, only the inclusion (19);
- M2 Theorem 16.10 has no declaration here (§4).

### General statements beside the filed ones (principle 3)

- **G1, the fairness hypothesis without the plus page.**
  - *Definition (§2(d)).* Fair⁰(z) is Fair(z) without its field PlusPage(z): SectionPage(z),
    ColdPage(z) and the fields (1)–(20). Fair(z) is Fair⁰(z) with PlusPage(z), as filed.
  - *Every statement of §§5–30 holds under Fair⁰(z)*, by its filed route. The design states
    Layers 2–5 under Fair⁰(z) ("From §6 on, Fair⁰(z) holds"). The filed forms are instances.
  - *§4(b), proved in §31(b).* For every boat z with Fair⁰(z), the printing stencil(z) gives
    Pages(press z), Gauges(press z), and the air carry₂ with AirPage. The route is §31's: SectionPage
    and ColdPage of press(z) come by §3 from the fields of Fair⁰(z), and the rest is §§25–30.
  - *Why it holds.* The plus page has three clauses, all about plus slots: ev(s, μ_s) = id;
    ev(s, y)∘vx(x, y, 1) = ev(s, x); and res(s, t)∘ev(s, x) = ev(t, x) (Part II §19(a)).
    - No route of §§5–31 cites any of them. The filed Scope says the page "is carried and not used".
    - Plus slots occur in the field (19) of §2 and in §28(b) (AirPage (1)). Both use Part II
      §19(a)'s *definition* of a plus slot, and §28(b)'s route uses the field (19), not the page.
    - The library agrees. The three clauses (plus_ev_self, plus_ev_one, plus_res) occur in none of
      the 56 restated `Rect` files. PlusPage occurs only in the class Fair, in hoist_plus and in
      CastOff's instance (report).
  - *Status:* T1 given the filed routes.
  - The filed Fair, §4 and §31 stay as filed. InterpolationAtRetainedPlacesPartV §23 proves Fair
    with its plus page, and §3 passes the plus page to hoist(z, h) for consumers that need it.
- **G2, the headline outright.**
  - *§31(c).* For every boat z with Fair⁰(z) (so in particular with Fair(z)), the conclusion of
    Regatta holds, with the class argument PrismAPI supplied by PL III §8.
  - PrismAPI is a proposition. The library proves it as a theorem (`RankCircuits/Spindle/Prism.lean`,
    prismAPI), so the objects defined under it do not depend on the proof.
  - *Route:* §31 (with G1) and PL III §8. *Status:* T1 given §31 and PL III §8.
  - The filed §31 Source line already says that "PrismAPI holds by
    PressureLawsAndTaggedPacketsPartIII §8". InterpolationAtRetainedPlacesPartV §27(c) applies
    exactly this form. The Part IV triage (its G2) does the same for that part's statements under
    PrismAPI.
  - The filed §§4 and 31 under the class argument stay as filed.
- **G3, the two linear facts of §12 for modules.** These are stated beside the filed §12(d)–(e),
  which stay as filed in a length category.
  - *§12(f), the fibre-product form of (e).* Let R be a ring, X, Y, Z, U be R-modules, and let
    f : X → Y, g : X → Z, a : Y → U and b : Z → U be linear. Suppose a∘f = b∘g, f is surjective and
    ker b ≤ g(ker f). Then the range of ⟨f, g⟩ : X → Y × Z is the kernel of the copairing of a and
    −b on Y × Z. In Mathlib's words: `LinearMap.range (f.prod g) = LinearMap.ker (a.coprod (-b))`.
  - *§12(g), the dimension form of (d).* Let K be a division ring and X, Y, Z be finite-dimensional
    K-vector spaces. Let f : X → Z, g : Y → Z, a : X → X, b : Y → Y, i : X → Y and r : Y → X be
    linear, with r∘i = id, r∘b = a∘r, g∘i = f and g∘b surjective. Then
    dim Z + dim X ≤ dim Y + rank(f∘a).
  - *Routes (T1):* the filed ones.
    - (f): ⊆ from a∘f = b∘g. For (y, z) with a y = b z, write y = f x. Then z − g x ∈ ker b, so
      z − g x = g x′ with f x′ = 0, and (y, z) = ⟨f, g⟩(x + x′).
    - (g): every z is g(b y) = f(a(r y)) + g(b y − i(a(r y))), and b y − i(a(r y)) ∈ ker r. So
      Z = g(ker r) + range(f∘a), and dim ker r = dim Y − dim X since r is onto.
    - Mathlib: `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`,
      `Submodule.finrank_map_le`.
  - *Searched:* Mathlib states `LinearMap.range_prod_le` and, for a product of two maps with
    ker f ⊔ ker g = ⊤, `LinearMap.range_prod_eq`, but not (f). No roadmap on main or in an open pull
    request states (f) or (g), and Tau Ceti has neither (report).
  - Both are statable from Mathlib alone (C9).

No other filed statement is a special case of a more general one that the sources support:
- §§5–11 are stated for every boat, every pair of stages and every pen;
- §§12(a)–(c) and 13 are stated for every model and every family of radial views;
- §§17–31 are stated for every fair boat (with G1, every boat with Fair⁰).
- The library's node exists only for bands that differ by a prime power, with the printed node
  length (§22, M2 Example 16.7). That is Part II's LensPage (Part II §15), not a restriction this
  part adds, and no source gives a route for other pairs.

## Suppliers

These are on the board, not on main, and must precede this roadmap in the merge order. None of them
is in `merge-order/ORDER.txt` yet. I checked that every id below exists in the supplier's filed text
(report).

- **RestrictionSpacesOfStations** (Part I; design #42910):
  - §8(b), (c), (e): roll images, the Galois connection, maps commute with rolls;
  - §9(a), (c), (d): free bars, Nakayama, the freeness criteria;
  - §11(a), (c): projectors and radial views, slices;
  - §§17–18 (18(a)): reduction data and red₂.
- **RestrictionSpacesOfStationsPartII** (triage on the board's main): §§1(c), 4(a)–(c), 7,
  8 (8(2)), 9, 10–15 (12: Seat, unwind, Mounts; 13: MM), 16(a), 17, 18(a), 18(c), 19(a)–(c) and
  20(a). Part II's triage lists exactly these for Part VI.
- **RestrictionSpacesOfStationsPartIII** (triage on the board's main): §3(a), (d) and §5(a), (d).
- **RestrictionSpacesOfStationsPartIV** (target #41563, triage submitted): §7 (the focus of a
  forking pair, the Chinese remainder selector) and §19(c) (one realisation at two shifts).
- **RestrictionSpacesOfStationsPartV** (target #41564, claimed): the names of the filed Owned line,
  at §§1(d), 2(b), 3(c), 4(c), 5(c)–(d), 6(a)–(b), 6(d)–(e), 6(g), 7(a)–(c), 8(a)–(c), 9(a)–(c),
  10(a)–(b), 12(c), 13(a), 13(c)–(d), 14(a), 14(c), 14(e)–(g), 15(b), 15(d), 16(a), 16(c),
  17(b)–(c), 18, 19(a), 19(c)–(f) and 20.
  - For example, §6(b) is vol(X ⊓ Y, Y) = vol(X, Y) = vol(X, X ⊔ Y); §6(e) is the volume of meets
    with O^I; §7(b) is vol(r^*(Y), X) = vol(Y, r_*(X)); §7(c) says that time(d) sends every land into
    itself; §8(a) says that winds keep volumes.
- **HyperfiniteLengthCategories** (HLC I; design #42849): §§4–12 (internal types, ★, legality).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1 (≤ₐ, =ₐ), §2 (scales, moderate, tiny),
  §6(a)–(b) (R_G, val, res; x ≤ y iff val x ≤ₐ val y).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §1; §§4–8 (7(b) equality from dimension,
  7(c) rank–nullity, 7(d) modularity; leakage); §9 (9(c)); §12 (12(c) rank–nullity on subobjects,
  12(d) leakage under images); §13 (13(a), 13(c)); §14(a).
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): §7 (PrismAPI, the class argument) and §8
  (PrismAPI holds, for G2).

None of these cites this part as a supplier, so there is no cycle. Parts I–V mention Part VI only
in their Scopes, and their triages list it as a consumer.

From Mathlib at the pin (each name checked):
- filters: `Filter.Eventually`, `Filter.eventually_and`, `Filter.Eventually.and`,
  `Filter.Eventually.mono`;
- for G3: `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range`, `LinearMap.ker`,
  `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`,
  `Submodule.finrank_map_le`;
- for the Classification of §12: `LinearMap.range_prod_le`, `LinearMap.range_prod_eq`.

Tau Ceti supplies nothing here.

**Merge order.** After HLC I–III, PL III and RestrictionSpacesOfStations Parts I–V; before
InterpolationAtRetainedPlaces I–V.

## Consumers

These board targets cite this part. I read the ids in their issue texts (data), and every id they
cite exists in the filed text.

- **InterpolationAtRetainedPlaces** (each part says that it proves SectionPage, ColdPage and
  PlusPage, the page fields of Fair, §2):
  - I (#41808): §§2, 31;
  - II (#41809): §2;
  - III (#41810): §§1, 2, 4, 31 (its Owned line: "RSS VI §§1–4 (boats, Fair, Regatta)");
  - IV (#41811): §2;
  - V (#41812): §§1, 2, the fields (1)–(20) of §2, 3, 4 and 31. Its §23 proves Fair for the boat of
    every coloured printing, its §24(a) uses §3, and its §27(c) applies §31.
- Through them, the family's end goals consume this part: RankAndOrderOfVanishing (open pull
  request #7620; §5.3 "The arithmetic joint statement" and §6.1 "The upper bound", the filed "why"),
  TateShafarevichFiniteness and ZerosOfEllipticLFunctions (open pull requests). None of them cites
  this part directly.

Not consumers: RestrictionSpacesOfStations Parts I–V name this part in their Scopes only, and
RestrictionToSynchronizedIntervalsPartVII proves the pages for other plates.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: `paper.pdf` in the authors' repository openai/math at commit 25d68c0. Apache-2.0,
    licence class author-page, certified in `sources.toml`. It has the same key and file as in the
    manifests of Parts I–IV.
  - Locators: C2.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, same edition and repository, `paper.pdf`; author-page, certified, same key. Theorem 3.34, p. 53.
- **OAI26lib.** The formal library `lean/OAI` of openai/math at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; author-page, certified.
  - Keyed by `EllipticRank/Ambient/Basin/Regatta.lean`. I read the other 59 restated files (the 56
    of `Rect`, and Boat, Fair, Hoist) and 7 located ones at the same commit through the same service:
    CastOff, Production, Main, Perform, Arithmetic, Spindle/Prism and Rebase/Raw.
  - Every filed line range encloses the declarations of C2.
- **Mathlib** at the pin, as listed under Suppliers.
- No book or paper beyond these. G3's routes are written above. No text is missing, so there is no
  `needs-references.toml` request.

## Risks

- **Nine suppliers, none on main.**
  - Part I and HLC I–III and PL III are available designs. Parts II and III have triages, Part IV a
    submitted triage, and Part V no triage yet.
  - This part cites about a hundred supplier ids (44 of them in Part V). The design rechecks each
    one at the supplier's README and records a Conventions table where a supplier renumbers (C3).
  - Part V is the heaviest supplier, with every land, pen, wind, berth and note. Its design may
    rename them, and Part VI follows its names.
  - A supplier that is a board package only, not yet an open content pull request, gives unresolved
    citations at the section check. The design applies the board's usual form for such suppliers.
- **The headline is conditional on Fair** (C8). No part of the family proves the twenty fields.
  InterpolationAtRetainedPlacesPartV §23 proves them for the collection's boats. That roadmap is a
  consumer, and its design is not written. This is the filed form, not a defect. The README must not
  present §31 as unconditional in Fair.
- **T2 routes** (C7). Layers 3–5 are mostly T2: the statement is exact, and the route names the
  Lean's steps with what each takes. Some steps hide scale side conditions that the Lean closes by
  tactics (for example the choices of pulses in §§24(c), 27(b) and 29(6)–(10)). The design must
  write them out or keep the T2 status. I checked the T2 statements I compared against the library
  (§§14, 17, 19–22, 28, 30), not their routes.
- **The acceptance test** (C9). Only G3, and §5(a) in its abstract form, are statable from Mathlib
  alone. Everything else needs the `Suggested` modules of nine roadmaps that are not on main.
  `Suggested.lean` must not fill the gap with sorried data.
- **Name collisions** (C5). L, B, U, p, d, q, res and slice each name two objects. Left as filed,
  the README would be ambiguous in Layers 2–5, where several meet in one clause.
- **Size** (C10). There are thirty-one sections with long routes. The design keeps the filed
  numbering (C1), so that the citations of InterpolationAtRetainedPlaces I–V stay valid.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and library,
  consulted as text; nothing was built. I checked by hand:
  - the T1 routes listed in C7 and §31's assembly;
  - G1 against the library, by searching all restated files;
  - G2 and G3;
  - every filed Source range, and the comparisons with M2 §15.1.5, Example 16.7, 16.1.5–16.1.6,
    Theorem 16.10 and Definition 16.11 and with M1 Theorem 3.34.

  The design checks the rest.
