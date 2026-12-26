# FIX-DESIGN-InterpolationAtRetainedPlacesPartV~2

This is the repair of the review REV-DESIGN-InterpolationAtRetainedPlacesPartV of 92d8862. The review raised one finding (F01, P2), three small corrections (C01–C03) and one format note (N01). Files changed: `packages/InterpolationAtRetainedPlacesPartV/design/README.md`, and `design/plan.json`, where only the two Check texts of C02 were mirrored. `sources.toml` is unchanged. No layer, section number, target or Lean name changed.

## F01 (P2) — applied

Old → new. The sounding: "for a focused signal of width w ≥ 0 …" → "for a scenery whose theater's setup has Laws, an estate of its desk kit, a focused signal …". The weight of a lock: "For a laden pool x of a run and p in its menu …" → "Under the prism statement PrismAPI, for a run with OffBook, a pool x laden for a lineup f on a hyperfinite type I, and p in its menu …".

Evidence. The finding holds.
- In OAI26lib Amb/Marina/Sounding.lean (extraction lines 36–38), `Sounding [Spectrum.WAPI]` quantifies `∀ (z : Scenery) [Laws z.theater.P], Estate z.desk → …`, as does 1.6 of the README.
- In OAI26lib Amb/Tide/Deadweight.lean, `variable [PrismAPI] [HFinite I]` (line 47) and `[z.toPlayhouse.OffBook]` (line 64) stand before `lock_sea` (line 66). `[Spectrum.WAPI] (g : Provisions z.p)` (line 88) stands before `weight_lock` (line 93) and `lock_earth` (line 110).
- The README states the same: the Layer 3 introduction says OffBook is assumed in the last clause of 3.14(a) and in 3.14(b), 3.14 makes I hyperfinite for floods and locks, and the Conventions make PrismAPI a class argument of 3.13–3.16.

Pattern. The review named Laws, the estate and OffBook. The same lock sentence also left out PrismAPI and the hyperfinite I, which Deadweight.lean line 47 and the README both require, so I added them. The words "the prism statement" moved to the first use of PrismAPI. The bullet on RestrictionSpacesOfStationsPartVI under `## Downstream consumers` restated 5.23 without provisions, PrismAPI or WAPI; it now carries them, as 5.23(a) does. The Summary's fair boat and performance already carry every hypothesis of 5.23 and 5.27(c).

## C01 (small correction) — applied

Old → new. In the Conventions bullet on citations, "Part I has … 5.22 …; … cited at the ids of their designs" → Parts I–IV, SimultaneousArithmeticRealization and ObstructionToMixingPartIII are cited by filed section number under the filed layer, as expected ids (schemes listed, no 5.22). HyperfiniteLengthCategories with Parts II, III and V, and RestrictionSpacesOfStationsPartII, are cited at their accepted designs' ids.

Evidence. Part I's filed text has 21 sections in six layers: §§1–4, 5–11, 12–14, 15, 16–19 and 20–21. So there is no 5.22, and this README cites none. The filed layer schemes are:
- Part II: 1–9, 10–15, 16–19, 20–27, 28–34.
- Part III: 1–2, 3–10, 11–12, 13–19, 20–26.
- Part IV: 1–3, 4–11, 12–14, 15–18, 19–26.
- SimultaneousArithmeticRealization: 1–6, 7–11, 12–15, 16–17, 18–19.
- ObstructionToMixingPartIII: 1–5, 6–7, 8–10, 11–13, 14–18, 19–21.

All 285 roadmap citations on the Needs lines resolve. Each one lies in its supplier's filed scheme, or is a heading of the accepted design or of the open head. The accepted designs show `review.json` status "accepted": HyperfiniteLengthCategories and its Parts II, III and V, and RestrictionSpacesOfStationsPartII.

Pattern. The supplier contracts said "at the ids of their designs" in three places. For RestrictionSpacesOfStationsPartII and the HyperfiniteLengthCategories family it now says "accepted design(s)". For SimultaneousArithmeticRealization and ObstructionToMixingPartIII it now says "at the section numbers of their filed texts, numbered as the Conventions say".

## C02 (small correction) — applied

Old → new. The "Order zero" Check of 1.3 said "so (a) says the probe of order 0 costs nothing". It now says "so the route of (a) gives the cost 0, at most the bound mass(k)·μ_b·μ that (a) states". The negative control of 2.9 said "so (b) cannot hold without w + 2 ≤ j·log p". It now says "so the route of (b) breaks without w + 2 ≤ j·log p". The same two texts in `plan.json` were changed to match.

Evidence. 1.3(a) states the payment at mass(k)·μ_b·μ, not at 0. At m = 0 the route's factor is m − (m − 1) = 0 − 0 = 0. For example, with the band (1, 2), k = [−1, 1] and μ = 1, the route gives 0 and the statement gives ≈ 0.353553. For 2.9, the instance w = 1, p = 2, j = 2 has −2 ≡ 2 mod 4 with |±2| ≤ e. That defeats the injectivity step of the route. It does not defeat (b): in a flow whose costs are all 0, every payment holds. Pattern: I recomputed the other Checks that say "so (x) gives" (1.6 "The integral land is free", 2.8 "No delay"). They follow from their statements as written.

## C03 (small correction) — applied

Old → new. The route of 5.25(d) gains one clause after the solo-rack projection. The same projection, applied at each voice i of the big rack, sends pull(cable(cubeKey x)) under the transferred ear of i onto pin(v, cubeKey x). Every ear_j of the chorus is such an ear, so ear_j maps plates(v, big).v(x) onto plates(v, solo).v(x).

Evidence, from OAI26lib Amb/Foyer/Splice.lean:
- `splice_pin` (extraction lines 56–58) holds at every voice of every run. It is derived from `splice_cable` (lines 33–36, the projection along the pocket, GlobalAndLocalRegisters §5.13(v)).
- `spliceEar_big` (lines 97–102) gives `∃ i, spliceEar i = ear j`.
- `big_pin` (lines 109–112) combines the two.

OAI26lib Amb/Foyer/CurtainCall.lean proves the clause `soloEar` by `big_pin` (extraction lines 54–57). Its Needs line is unchanged: GlobalAndLocalRegisters §5.13, InterpolationAtRetainedPlacesPartIII 3.11 (the trace mask) and InterpolationAtRetainedPlacesPartIII 5.21 (voices and ears) were already on it. 5.26 stays out of the needs of 5.25, as the review asks.

## N01 (format note) — applied differently

Old → new. Every citation of RestrictionSpacesOfStationsPartII on the Needs lines and in the Dependencies paragraphs is now signed: `RestrictionSpacesOfStationsPartII 1.2` → `RestrictionSpacesOfStationsPartII §1.2`. That covers 3.13, 3.14, 4.19, 4.20, 4.22, 5.24 and 5.25, and Layers 3–5. The other board suppliers stay unsigned, and the Conventions sentence says which suppliers are signed.

Why only this supplier. The note makes the signed form the house style "when the suppliers have texts that the section check can read". RestrictionSpacesOfStationsPartII now meets that condition: it is an open roadmap pull request, and the section check reads it at #9230, 8a7fff1. The others do not, because they have no roadmap pull request and are not on main:
- Parts I–IV of the family;
- SimultaneousArithmeticRealization and ObstructionToMixingPartIII;
- HyperfiniteLengthCategories and its Parts II, III and V.

Signing those would turn each citation into an UNRESOLVED line of an unknown name, and would make no edge visible. The package signs them once their texts are readable.

I compared the eight cited sections of RestrictionSpacesOfStationsPartII between its accepted design and the open head:
- 1.1, 1.2, 3.8, 3.13 and 5.19 are identical.
- 3.9 and 3.16 differ in one Check only.
- 4.18 now recalls tensor lifts from RestrictionSpacesOfStationsPartIV and moves their integrality to its 4.21. Gauges is still clause (c), and Gauges is all this roadmap uses.

## Checks

Dependency check, after the edits:

    candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 145 roadmaps, 756 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

Section check, after the edits:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at 7c69287); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
    sections: 0 finding(s) against 3388d22e5af6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

RestrictionSpacesOfStationsPartII is now among the heads that the check reads.

Negative control. On a scratch copy whose Needs line of 3.13 cites `RestrictionSpacesOfStationsPartII §1.97`, the same check gives exactly one line, `UNRESOLVED: …:439: RestrictionSpacesOfStationsPartII §1.97: not in the README` (1 finding). So the signed citations of that supplier are read against its head, not dropped.

Plan validator (`design.validate_plan`): no problems. Summary: "design of InterpolationAtRetainedPlacesPartV: 5 layers, 27 targets, 46 tests, 0 gaps".

Elaboration: none. A design has no `Suggested.lean`.

## Supplier citations of the changed sections

The table has one row for each roadmap citation on the Needs lines of the sections this repair changed. Those are 1.3 and 2.9 (a Check), 5.25 (route and signs), and 3.13, 3.14, 4.19, 4.20, 4.22 and 5.24 (signs only). The heading in "found" was read at the text named in brackets. A filed-text supplier is found by its filed section number within its filed layer.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes: "Worlds: hits, quietness, tags and carrying" (open roadmap head) | yes: worlds, labels, Hit, projections, carrying | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes: "Reads, tests and recoverability" (open roadmap head) | yes: reads, tests and their order | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | yes: "The flow laws" (open roadmap head) | yes: the flow laws | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | yes: "Probing" (open roadmap head) | yes: Sound and Probing, the digit rule | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "Witt prisms" (open roadmap head) | yes: prisms and PrismAPI | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes: "Consequences of the flow laws" (open roadmap head) | yes: order on tests, monotone costs, additive and bounded tests | unit changed in a Check only (C02); citation unchanged |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes: "Slope sectors and their mass" (open roadmap head) | yes: sectors, faces, cones, mass | unit changed in a Check only (C02); citation unchanged |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | yes: "Relative indices, lengths and gaps" (open roadmap head) | yes: lengths of lattices of a prism | unit changed in a Check only (C02); citation unchanged |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | yes: "Atlases, chips and cells" (open roadmap head) | yes: atlases, chips, cells, scanners and fit | unit changed in a Check only (C02); citation unchanged |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | yes: filed §16, under its filed Layer 5 (no accepted text) | yes: panes, rays, hearing, coefficient modules, blends | unit changed in a Check only (C02); citation unchanged |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes: "Reads, tests and recoverability" (open roadmap head) | yes: reads, tests and their order | unit changed in a Check only (C02); citation unchanged |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes: "The flow laws" (open roadmap head) | yes: the flow laws | unit changed in a Check only (C02); citation unchanged |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes: "Probing" (open roadmap head) | yes: Sound and Probing, the digit rule | unit changed in a Check only (C02); citation unchanged |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes: "Sensors and the pressure laws" (open roadmap head) | yes: Laws | unit changed in a Check only (C02); citation unchanged |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes: "Consequences of the flow laws" (open roadmap head) | yes: order on tests, monotone costs, additive and bounded tests | unit changed in a Check only (C02); citation unchanged |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes: "Crates" (open roadmap head) | yes: crates and their indices | unit changed in a Check only (C02); citation unchanged |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes: "Atlases, chips and cells" (open roadmap head) | yes: atlases, chips, cells, scanners and fit | unit changed in a Check only (C02); citation unchanged |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unit changed in a Check only (C02); citation unchanged |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes: filed §7, under its filed Layer 2 (no accepted text) | yes: boxes of integers and their count | unit changed in a Check only (C02); citation unchanged |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes: filed §16, under its filed Layer 5 (no accepted text) | yes: panes, rays, hearing, coefficient modules, blends | unit changed in a Check only (C02); citation unchanged |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes: "The world rules" (open roadmap head) | yes: WAPI (world rules and tag rule) | unchanged |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "Witt prisms" (open roadmap head) | yes: prisms and PrismAPI | unchanged |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes: "The plant" (open roadmap head) | yes: the mute and its laws (ii)–(x) | unchanged |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes: "Atlases, chips and cells" (open roadmap head) | yes: atlases, chips, cells, scanners and fit | unchanged |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unchanged |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes: "Density and volume" (open roadmap head) | yes: density and volume | unchanged |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes: "Matrices at a station" (open roadmap head) | yes: fare(p, e) = e·log p/n and its clause (d) | section sign added (N01); read at the head by the section check |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes: "Transfer and the quotation" (accepted design) | yes: transfer | unchanged; written without a sign (Conventions) |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes: "Spaces, laws, plots, legal elements" (accepted design) | yes: legality | unchanged; written without a sign (Conventions) |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes: filed §15, under its filed Layer 2 (no accepted text) | yes: provisions | unchanged; written without a sign (Conventions) |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes: filed §28, under its filed Layer 5 (no accepted text) | yes: OffBook, master, fold, inked productions | unchanged; written without a sign (Conventions) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes: "The world rules" (open roadmap head) | yes: WAPI (world rules and tag rule) | unchanged |
| 3.14 | RestrictionSpacesOfStations §5.18 | yes: "Reduction operations" (open roadmap head) | yes: reductions red₂, their dimensions and products | unchanged |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unchanged |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | yes: "Density and volume" (open roadmap head) | yes: density and volume | unchanged |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | yes: "Matrices at a station" (open roadmap head) | yes: fare(p, e) = e·log p/n and its clause (d) | section sign added (N01); read at the head by the section check |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes: "Laws of orders of magnitude" (accepted design) | yes: orders of magnitude ≲ and ≈ | unchanged; written without a sign (Conventions) |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes: "The residue field and the residue map" (accepted design) | yes: the residue field, val and res | unchanged; written without a sign (Conventions) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: "Detection, length, rank–nullity and modularity for zones" (accepted design) | yes: rank–nullity; a zone inside another of no smaller dimension equals it | unchanged; written without a sign (Conventions) |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | yes: filed §15, under its filed Layer 2 (no accepted text) | yes: provisions | unchanged; written without a sign (Conventions) |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes: filed §28, under its filed Layer 5 (no accepted text) | yes: OffBook, master, fold, inked productions | unchanged; written without a sign (Conventions) |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes: filed §22, under its filed Layer 5 (no accepted text) | yes: plain and tapped reads, the image law | unchanged; written without a sign (Conventions) |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes: "The plant" (open roadmap head) | yes: the mute and its laws (ii)–(x) | unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes: "Rods and pens" (open roadmap head) | yes: rods, pens, time(d) | unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes: "Winds: gusts, ballasts, strokes, jibs and nibs" (open roadmap head) | yes: winds, strokes, nibs | unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes: "Walls, the raise, digits, prunings and bows" (open roadmap head) | yes: prunings, place flags, grounds and zip | unchanged |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes: "Matrices at a station" (open roadmap head) | yes: fare(p, e) = e·log p/n and its clause (d) | section sign added (N01); read at the head by the section check |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes: "Transfer and the quotation" (accepted design) | yes: transfer | unchanged; written without a sign (Conventions) |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes: filed §16, under its filed Layer 5 (no accepted text) | yes: panes, rays, hearing, coefficient modules, blends | unchanged; written without a sign (Conventions) |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes: filed §13, under its filed Layer 3 (no accepted text) | yes: benches | unchanged; written without a sign (Conventions) |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes: filed §15, under its filed Layer 4 (no accepted text) | yes: listeners and their radius | unchanged; written without a sign (Conventions) |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes: filed §16, under its filed Layer 4 (no accepted text) | yes: short, tight and tracked listeners | unchanged; written without a sign (Conventions) |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "Witt prisms" (open roadmap head) | yes: prisms and PrismAPI | unchanged |
| 4.20 | GlobalAndLocalRegisters §5.14 | yes: "The plant" (open roadmap head) | yes: the mute and its laws (ii)–(x) | unchanged |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | yes: "Pixels, buoyant data and boats" (open roadmap head) | yes: pixels, buoyant data, boats, the germ | unchanged |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unchanged |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | yes: "Walls, the raise, digits, prunings and bows" (open roadmap head) | yes: prunings, place flags, grounds and zip | unchanged |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | yes: "Matrices at a station" (open roadmap head) | yes: fare(p, e) = e·log p/n and its clause (d) | section sign added (N01); read at the head by the section check |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes: filed §33, under its filed Layer 5 (no accepted text) | yes: Spot, Size, Handy | unchanged; written without a sign (Conventions) |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | yes: filed §16, under its filed Layer 4 (no accepted text) | yes: short, tight and tracked listeners | unchanged; written without a sign (Conventions) |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | yes: filed §17, under its filed Layer 4 (no accepted text) | yes: card sounds and bench listeners | unchanged; written without a sign (Conventions) |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | yes: "The world rules" (open roadmap head) | yes: WAPI (world rules and tag rule) | unchanged |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "Witt prisms" (open roadmap head) | yes: prisms and PrismAPI | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | yes: "Lands" (open roadmap head) | yes: lands, O^I, crates_j, Fl | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | yes: "Rods and pens" (open roadmap head) | yes: rods, pens, time(d) | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | yes: "Winds: gusts, ballasts, strokes, jibs and nibs" (open roadmap head) | yes: winds, strokes, nibs | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | yes: "Rooms, ghosts and berths" (open roadmap head) | yes: ghosts and plain berths, clause (b) | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | yes: "Exchanging p against U on a berth" (open roadmap head) | yes: clause (f) | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | yes: "Notes, taxes and visas" (open roadmap head) | yes: Note | unchanged |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | yes: "Widths and live slots" (open roadmap head) | yes: widths, live slots, floorWide, slotCap, basic | section sign added (N01); read at the head by the section check |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | yes: "Matrices at a station" (open roadmap head) | yes: fare(p, e) = e·log p/n and its clause (d) | section sign added (N01); read at the head by the section check |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | yes: "The mask page and the price page" (open roadmap head) | yes: MM (the mask page) | section sign added (N01); read at the head by the section check |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | yes: "Plus slots and air" (open roadmap head) | yes: plus slots, the air and AirPage | section sign added (N01); read at the head by the section check |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | yes: "The residue field and the residue map" (accepted design) | yes: the residue field, val and res | unchanged; written without a sign (Conventions) |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: "Detection, length, rank–nullity and modularity for zones" (accepted design) | yes: rank–nullity; a zone inside another of no smaller dimension equals it | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | yes: filed §14, under its filed Layer 3 (no accepted text) | yes: common denominators and twists | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | yes: filed §17, under its filed Layer 5 (no accepted text) | yes: the duo law | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | yes: filed §15, under its filed Layer 2 (no accepted text) | yes: provisions | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | yes: filed §23, under its filed Layer 5 (no accepted text) | yes: the tapped axis and tapped-map identity | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | yes: filed §24, under its filed Layer 5 (no accepted text) | yes: axes, sheets, Starry, pairzones | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | yes: filed §25, under its filed Layer 5 (no accepted text) | yes: Colored and coloured printings | unchanged; written without a sign (Conventions) |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | yes: filed §17, under its filed Layer 4 (no accepted text) | yes: card sounds and bench listeners | unchanged; written without a sign (Conventions) |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes: "The world rules" (open roadmap head) | yes: WAPI (world rules and tag rule) | unchanged |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "Witt prisms" (open roadmap head) | yes: prisms and PrismAPI | unchanged |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | yes: "Hoisting a printing" (open roadmap head) | yes: stitch and hoist | unchanged |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | yes: "The statement" (open roadmap head) | yes: Regatta | unchanged |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | yes: "Pages, trials and factories" (open roadmap head) | yes: Pages | section sign added (N01); read at the head by the section check |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | yes: "Tensor units, universal orders and the gauge law" (open roadmap head) | yes: Gauges, clause (c) | section sign added (N01); read at the head by the section check |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | yes: "Plus slots and air" (open roadmap head) | yes: plus slots, the air and AirPage | section sign added (N01); read at the head by the section check |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | yes: filed §1, under its filed Layer 1 (no accepted text) | yes: soundstages | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | yes: filed §9, under its filed Layer 1 (no accepted text) | yes: Canopy | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | yes: filed §15, under its filed Layer 2 (no accepted text) | yes: provisions | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | yes: filed §32, under its filed Layer 5 (no accepted text) | yes: NilSale | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | yes: filed §11, under its filed Layer 3 (no accepted text) | yes: scope laws, showpieces, souvenirs, trace masks | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes: filed §24, under its filed Layer 5 (no accepted text) | yes: axes, sheets, Starry, pairzones | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | yes: filed §25, under its filed Layer 5 (no accepted text) | yes: Colored and coloured printings | unchanged; written without a sign (Conventions) |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | yes: filed §26, under its filed Layer 5 (no accepted text) | yes: boats, Launch and Hall | unchanged; written without a sign (Conventions) |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes: "The mill" (open roadmap head) | yes: the zone of a bundle and its image along a projection, clause (v) | route of (d) now applies (v) at each voice (C03) |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes: "Quotes, clients, carts and the raw sale" (open roadmap head) | yes: Sale | unchanged |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes: "Synchronised cuts" (open roadmap head) | yes: Sync | unchanged |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes: "Rooted and watered plates, spans and rebased sheets" (open roadmap head) | yes: rooted and watered plates | unchanged |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes: "The section page" (open roadmap head) | yes: the section page and dim V(x) | section sign added (N01); read at the head by the section check |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes: "Plus slots and air" (open roadmap head) | yes: plus slots, the air and AirPage | section sign added (N01); read at the head by the section check |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes: "The collection's sequences of scales; internal permutations" (accepted design) | yes: Ej, EjS and the comparisons of the stage limits | unchanged; written without a sign (Conventions) |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: "Detection, length, rank–nullity and modularity for zones" (accepted design) | yes: rank–nullity; a zone inside another of no smaller dimension equals it | unchanged; written without a sign (Conventions) |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes: filed §10, under its filed Layer 2 (no accepted text) | yes: the roof | unchanged; written without a sign (Conventions) |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes: filed §11, under its filed Layer 3 (no accepted text) | yes: scope laws, showpieces, souvenirs, trace masks | unchanged; written without a sign (Conventions) |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes: filed §21, under its filed Layer 5 (no accepted text) | yes: runs, feeds, voices and ears | unchanged; written without a sign (Conventions) |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes: filed §24, under its filed Layer 5 (no accepted text) | yes: axes, sheets, Starry, pairzones | unchanged; written without a sign (Conventions) |

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, the sounding | X = O^I; X = Fl; w = 0 with ent(y) = 0; a scenery without Laws | at O^I the first bound reads fee ≤ 0 + scanTime·8·taper; at Fl the second reads 0 ≤ scanTime·((w + 8)·taper − ent(x)), true as ent(x) ≤ (w + 2)·taper; the route needs 3·taper ≤ 8·taper and 6·taper ≤ 8·taper; without Laws neither the data processing used by 1.5(b) nor the chamber of 1.4 is available, and `Sounding` quantifies only over sceneries with Laws | agrees with 1.6 and `Sounding` once Laws and the estate are named | F01 |
| Summary, the weight of a lock | X = Fl; X = O^I; a run without OffBook | vol(Fl, Fl ⊓ O^I) = vol(Fl, Fl) = 0, matching lock = ⊥; at O^I, strings·vol(Fl, O^I) ≈ val dim flood (3.14(a)), matching lock = flood; without OffBook the siren is not valid (an inked production, InterpolationAtRetainedPlacesPartII 5.28) and `lock_sea` is not stated | agrees with 3.14 and Deadweight.lean once OffBook, PrismAPI and hyperfinite I are named | F01 |
| Downstream consumers, the RSS VI bullet | a run with OffBook and Starry but no provisions | 5.23(a) takes provisions (the estate behind 3.13(c), 3.14(b) and 3.16(c)) | the bullet now states what 5.23 proves | F01 pattern |
| 1.3 Check "Order zero" | m = 0, band (1, 2), k = [−1, 1], μ = 1 | route: (0 − 0)·0.353553·1 = 0; bound (1/√2)·(1/2)·1 ≈ 0.353553; 0 ≤ 0.353553 | the Check now claims the route's value | C02 |
| 2.9 negative control | w = 1, p = 2, j = 2; a flow with all costs 0 | 3 > 2·log 2 ≈ 1.386294; abs(±2) ≤ e ≈ 2.718282; −2 ≡ 2 mod 4 with −2 ≠ 2; in the zero-cost flow every Pays holds, so (b) holds there | the instance breaks the route, not (b) | C02 |
| 5.25(d), third clause | solo rack (one voice, spliceEar = id); big rack, j in the chorus | solo: the image of pull(cable k) under id is pin(v, k) (`solo_pin`); big: some i has spliceEar(i) = ear_j (`spliceEar_big`), and `splice_pin` at i gives pin(v, k) | the clause has its input | C03 |
| Conventions, the family's numbering | section counts per filed text | Part I 4 + 7 + 3 + 1 + 4 + 2 = 21 (no 22); Part II 9 + 6 + 4 + 8 + 7 = 34; Part III 2 + 8 + 2 + 7 + 7 = 26; Part IV 3 + 8 + 3 + 4 + 8 = 26; SimultaneousArithmeticRealization 6 + 5 + 4 + 2 + 2 = 19; ObstructionToMixingPartIII 5 + 2 + 3 + 3 + 5 + 3 = 21; all 285 Needs citations resolve | 5.22 was a slip | C01 |
| N01, the RestrictionSpacesOfStationsPartII citations | its eight cited sections, accepted design against the open head | five identical; 3.9 and 3.16 differ in one Check; 4.18(c) Gauges unchanged | the signed citations state what is used | N01 |

## Ownership against open work

No construction was added, so no new ownership question arises. Owners named in the changed text: RestrictionSpacesOfStationsPartII (read at its open head #9230) and GlobalAndLocalRegisters §5.13 (read at #9167). The ownership the review checked is unchanged.

## For the maintainer

- **The review's first question (sequencing).** Parts I–IV of the family, SimultaneousArithmeticRealization and ObstructionToMixingPartIII are still in no merge order and have no accepted text, so this design waits for theirs. HyperfiniteLengthCategories (with Parts II, III and V) and RestrictionSpacesOfStationsPartII are now in `ORDER.txt`. No edit of this package can place the other six.
- **The review's second question (3.16(c)).** The pair clause raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p) is filed §16(c) and stays as filed. Its route is 3.14(b) at the laden masts (3.15(b), `laden₂`), carried by the span isomorphism pull × pull (3.15(c), `anchors`), as in the library's `lock_earth`.
- **Signing the remaining suppliers.** When the family's parts, SimultaneousArithmeticRealization, ObstructionToMixingPartIII and the HyperfiniteLengthCategories family get texts that the section check reads (an open roadmap pull request or main), the package should sign their citations as N01 asks, and confirm the ids against those texts.
- **RestrictionSpacesOfStationsPartII 4.18 at its head** differs from its accepted design: tensor-lift integrality moved to its 4.21. This roadmap cites only Gauges, clause (c), which is unchanged.
- **Names.** No id or name that another roadmap cites changed.

## Beyond the filed text

Nothing is added beyond the filed text. The Summary now restates the hypotheses that the filed §§6 and 14 and the filed Layer 3 paragraph already give.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §3 | 1.3 (one Check reworded) | same |
| §6 | 1.6 (unchanged); the Summary now carries its Laws and estate | same |
| §9 | 2.9 (one Check reworded) | same |
| §13 | 3.13 (Needs sign only) | same |
| §14 | 3.14 (Needs sign only); the Summary now carries OffBook, as in the filed Layer 3 paragraph | same |
| §19 | 4.19 (Needs sign only) | same |
| §20 | 4.20 (Needs sign only) | same |
| §22 | 4.22 (Needs sign only) | same |
| §23 | 5.23 (unchanged); the consumer note now names provisions, PrismAPI and WAPI | same |
| §24 | 5.24 (Needs sign only) | same |
| §25 | 5.25 (one route sentence for (d); Needs signs) | same |
