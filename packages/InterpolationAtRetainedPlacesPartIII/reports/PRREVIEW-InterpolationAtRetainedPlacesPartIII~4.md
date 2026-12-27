# Review of InterpolationAtRetainedPlacesPartIII (pull request #9349 at b7018da)
**Verdict:** accepted

**Summary.** Accepted: the 56 changed lines repair the previous review's finding on unsigned supplier citations (every supplier section id in the README now carries the section sign, all 60 moved citations are present in the Dependencies paragraphs, and the dependency check reads the five suppliers concerned) and the description now matches the head. No finding of this round; the one earlier finding that remains, on SimultaneousArithmeticRealization, is deferred to the board and does not count here. No small correction and one format note, not blocking; nothing is left for a human to decide.

## N01 — Twenty-two needs lines name five suppliers without section ids and send the reader to the layer's Dependencies paragraph

The needs lines of 1.1, 1.2, 2.3–2.10, 2.29, 3.11, 3.12, 4.13, 4.16–4.18 and 5.20–5.24 end with "the sections of … that the Dependencies of this layer list for this section" (for instance the needs line of 2.29, line 350) for HyperfiniteLengthCategories, its Parts II, III and V, and SimultaneousArithmeticRealization. The ids are all in the Dependencies paragraphs, signed and section by section, so nothing is lost to a reader; but section-by-section scheduling reads the needs lines. When one of these five roadmaps has a text in the repository, its signed ids would go back on the needs lines (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.11 and 3.12` on 2.29), as for every other supplier.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: line 32 now reads "Every supplier section written on a line of needs or in a Dependencies paragraph follows the roadmap's full name with the section sign"; no unsigned supplier id remains (0 found), and the 60 ids stand in the Dependencies paragraphs.
- C01 — repaired: the description now reads "The README also rests on HyperfiniteLengthCategories and its Parts II, III and V, which precede it in the merge order but have no pull request yet", names InterpolationAtRetainedPlaces among the open suppliers, and says "all five".

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.29, the graph criterion, whose needs line and route cite HyperfiniteLengthCategoriesPartIII §§3.9, 3.11 and 3.12 | finite-dimensional spaces, X = Y = k: R the diagonal; R = k × k; R = 0 × k; X = 0, R = 0 | diagonal: 1 ≤ 1 ≤ 1, vert = 0, graph of id; k × k: dim R = 2 > 1, vert = k, no graph; 0 × k: dim dom = 0 < 1, no graph; zero: 0 ≤ 0 ≤ 0, graph | holds on both positive cases; each failed inequality has a non-graph; dim vert + dim dom = dim R: 0 + 1 = 1, 1 + 1 = 2, 1 + 0 = 1 | none |
| Conventions, "named without ids … the Dependencies paragraph lists those sections section by section" | the 60 needs-line citations of the five suppliers at `e6724e6` against the five Dependencies paragraphs at this head, per section | 60 of 60 present under the same section, with the same split between statement and Checks; 22 needs lines name exactly the roadmaps they cited before (0 mismatches) | the sentence is true; no citation lost or added | none |
| Conventions, "follows the roadmap's full name with the section sign, § before one id and §§ before a list or a range" | every "Name id" without sign; every "§id, id" or "§id and id" list on needs lines and in Dependencies paragraphs | 0 unsigned ids; 0 lists after a singular sign | the sentence is true | none |
| The supplier edges of the five roadmaps, as the dependency check reads them | two probe copies: a later roadmap named without ids on the needs line of 1.1; a later roadmap cited with a sign in Layer 1 Dependencies | both copies: an UPWARD line at the edited line (82, 127), 3 problems; the head itself: 0 problems | both forms are read as supplier edges; the four HyperfiniteLengthCategories roadmaps are earlier in the merge order | none |

The rows for the statements the diff does not touch stand as in the previous review, of `e6724e6`.

Supplier citations of the changed sections: one row for each roadmap a needs line of the 22 changed sections cites. The change touches only the citations of the five suppliers the needs lines name without ids (their ids are in the Dependencies paragraphs); the other citations are unchanged, and each was resolved again at the supplier's current open head: the heading under the cited id, at the line given, and the terms this roadmap takes from it in the section's text (64 distinct supplier sections, 0 missing; two clauses read in full, SimultaneousFeasibilityOfPrices §1.7(c) and ActivationOfProjectedProductsPartII §1.2(b)–(c)). The four HyperfiniteLengthCategories roadmaps were read as accepted designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7 and 1.21 | #9131, lines 134, 211, 255 | yes | kits; station parameters; the regular representation in a basis |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2 and 1.3 | #9230, lines 82, 111 | yes | mat, OK, natMat, CheapB; coordinates, act, the surcharge |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | #9112, line 331 | yes | grids, scope, grid motors and actions |
| 1.1 | HyperfiniteLengthCategories §2.5 | design, §2.5 | yes | transfer and the quotation |
| 1.2 | RestrictionSpacesOfStations §5.17 | #9131, line 579 | yes | reduction data and gauges |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | #9230, line 137 | yes | motors, chassis, liners, sheets |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7 and 2.12 | #9112, lines 331, 464 | yes | grids, scope, grid motors and actions; mesh parameters, Watered |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13 and 5.15 | #9167, lines 181, 413, 465, 536 | yes | inputs, d = 1/l; compiler pairings; the mill, clauses (i), (iv), (v); yields and deliveries |
| 1.2 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6 and 1.8 | #9347, lines 70, 171, 208 | yes | views, soundstages; pads, raw registers; playhouses |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | #9230, line 269 | yes | SectionPage (for the Checks only) |
| 1.2 | HyperfiniteLengthCategories §4.12 | design, §4.12 | yes | packing of families |
| 1.2 | HyperfiniteLengthCategoriesPartII §5.14 | design, §5.14 | yes | the scale sequences |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.22 and 4.17 | design, §§2.22, 4.17 | yes | Checks only: vector spaces; weights |
| 2.3 | RestrictionSpacesOfStations §3.13 | #9131, line 459 | yes | whole objects, byMap and its laws |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.10, 3.11, 3.12 and 3.13; §2.22 | design, all seven | yes | length categories, objects, products, relations, maps; §2.22 for Checks |
| 2.4 | RestrictionSpacesOfStations §3.13 | #9131, line 459 | yes | whole objects, byMap and its laws |
| 2.4 | ObstructionToMixingPartII §1.1 | #9331, line 371 | yes | actions of a stock on an object |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15 and 4.17 | design | yes | maps, isomorphisms, products, weights |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | #8975, line 220 | yes | (b) Blanket; (c) Prices, p in convexHull(E(m)) |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10 and 5.13 | #9167, lines 212, 337, 465 | yes | good worlds and evaluation; bounded readers; the mill, clauses (i), (iv), (v) |
| 2.5 | InterpolationAtRetainedPlacesPartII §§1.3 and 1.7 | #9347, lines 123, 190 | yes | programs, productions; notes, Sharp |
| 2.5 | SimultaneousArithmeticRealization §§2.7, 3.13, 3.14 and 3.15 | absent | unresolved | D01 |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | design, §2.6 | yes | residue field and residue map |
| 2.6 | GlobalAndLocalRegisters §5.13 | #9167, line 465 | yes | the mill, clauses (i), (iv), (v) |
| 2.6 | RestrictionSpacesOfStations §§3.13 and 5.17 | #9131, lines 459, 579 | yes | whole objects, byMap and its laws; reduction data and gauges |
| 2.6 | InterpolationAtRetainedPlacesPartII §§1.5, 1.6 and 1.7 | #9347, lines 155, 171, 190 | yes | ink, performances; pads, raw registers; notes, Sharp |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | design, §2.6 | yes | residue field |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 and 4.17 | design | yes | subobjects, isomorphisms, weights |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.7 | #9347, line 190 | yes | notes, Sharp |
| 2.7 | SimultaneousArithmeticRealization §§1.2 and 3.15 | absent | unresolved | D01 |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | design, §3.13 | yes | Checks only |
| 2.8 | GlobalAndLocalRegisters §5.13 | #9167, line 465 | yes | the mill, clauses (i), (iv), (v) |
| 2.8 | SimultaneousArithmeticRealization §3.14 | absent | unresolved | D01 |
| 2.9 | RestrictionSpacesOfStations §3.13 | #9131, line 459 | yes | whole objects, byMap and its laws |
| 2.9 | InterpolationAtRetainedPlacesPartII §§1.6 and 1.7 | #9347, lines 171, 190 | yes | pads, raw registers; notes, Sharp |
| 2.9 | SimultaneousArithmeticRealization §§1.2, 3.14 and 3.15 | absent | unresolved | D01 |
| 2.10 | ObstructionToMixingPartII §1.1 | #9331, line 371 | yes | actions of a stock on an object |
| 2.10 | InterpolationAtRetainedPlacesPartII §§1.6 and 1.7 | #9347, lines 171, 190 | yes | pads, raw registers; notes, Sharp |
| 2.10 | InterpolationAtRetainedPlacesPartII §1.2 | #9347, line 99 | yes | sceneries (for the Checks only) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §4.17 | design, §4.17 | yes | weights and dimension of a product |
| 2.29 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11 and 3.12; §§2.22 and 3.23 | design | yes | §3.9(c): U ≤ V and dim V ≤ dim U give U = V; §3.11(b), (d); §3.12(a); the last two for Checks |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18 and 5.19 | #9230, lines 51, 82, 137, 229, 500, 558, 624 | yes | widths, live slots; mat, OK, natMat, CheapB; motors, chassis, liners, sheets; printings and plates; Pages, clause (a); Gauges, clause (c); plus slots and PlusPage |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9 and 2.12 | #9112, lines 331, 354, 371, 464 | yes | grids, scope, grid motors and actions; column masks; quotes, clients, carts, Sale; mesh parameters, Watered |
| 3.11 | ObstructionToMixingPartIII §6.21 | #9311, line 761 | yes | (b) Veto; (d) the goal |
| 3.11 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6, 1.7, 1.8 and 1.9 | #9347, lines 70, 171, 190, 208, 222 | yes | views, soundstages; pads, raw registers; notes, Sharp; playhouses; the canopy |
| 3.11 | InterpolationAtRetainedPlacesPartII §2.13 | #9347, line 310 | yes | premises (for the Checks only) |
| 3.11 | HyperfiniteLengthCategories §3.6 | design, §3.6 | yes | internal maps and the index |
| 3.12 | InterpolationAtRetainedPlacesPartII §§1.4, 1.8, 2.13, 2.14, 2.15 and 3.19 | #9347, lines 141, 208, 310, 328, 342, 422 | yes | snapshots; playhouses; premises; booking; provisions; Choreography |
| 3.12 | ObstructionToMixingPartIII §6.21 | #9311, line 761 | yes | (b) Veto; (d) the goal |
| 3.12 | GlobalAndLocalRegisters §5.15 | #9167, line 536 | yes | yields and deliveries |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | #7656, line 366 | yes | world rules, tag rule, WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | #8415, line 412 | yes | WAPI from PrismAPI; WAPI holds (for the primed clauses only) |
| 3.12 | SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17 | absent | unresolved | D01 |
| 3.12 | HyperfiniteLengthCategoriesPartV §1.2 | design, §1.2 | yes | (d): Ready |
| 3.12 | HyperfiniteLengthCategories §2.5 | design, §2.5 | yes | transfer |
| 4.13 | SimultaneousArithmeticRealization §2.7 | absent | unresolved | D01 |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates, act, the surcharge |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | #7656, line 271 | yes | the flow laws |
| 4.16 | InterpolationAtRetainedPlaces §2.6 | #9373, line 216 | yes | (a): finite subadditivity of ent |
| 4.16 | InterpolationAtRetainedPlacesPartII §1.2 | #9347, line 99 | yes | sceneries |
| 4.16 | SimultaneousArithmeticRealization §§2.8, 2.9 and 2.10 | absent | unresolved | D01 |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | #8982, lines 91, 118 | yes | (b)–(c): types and their closure rules; (d): H_x = ent on a rig, capacity |
| 4.17 | InterpolationAtRetainedPlaces §§1.1, 1.3, 1.4 and 2.7 | #9373, lines 62, 119, 150, 248 | yes | marks; entries, hues; crayons, spray, wires; (b): integer boxes |
| 4.17 | InterpolationAtRetainedPlacesPartII §§1.6 and 3.16 | #9347, lines 171, 369 | yes | pads, raw registers; letters, walks |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | #7656, line 475 | yes | Sensors, Laws |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | #8415, line 373 | yes | PrismAPI holds (for (c′) only) |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates, act, the surcharge (for the Checks only) |
| 4.17 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | D01 |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates, act, the surcharge |
| 4.18 | PressureLawsAndTaggedPackets §§2.3 and 2.5 | #7656, lines 423, 475 | yes | Grading; Sensors, Laws |
| 4.18 | InterpolationAtRetainedPlaces §§1.1, 1.4 and 2.6 | #9373, lines 62, 150, 216 | yes | marks; crayons, spray, wires; (a): finite subadditivity of ent |
| 4.18 | InterpolationAtRetainedPlacesPartII §§3.16 and 3.17 | #9347, lines 369, 386 | yes | letters, walks; flyers, Print |
| 4.18 | SimultaneousArithmeticRealization §§2.7 and 3.13 | absent | unresolved | D01 |
| 5.20 | GlobalAndLocalRegisters §3.9 | #9167, line 311 | yes | bundles, prod, capacity, cost, entropy readers |
| 5.20 | InterpolationAtRetainedPlacesPartII §1.6 | #9347, line 171 | yes | pads, raw registers |
| 5.20 | SimultaneousArithmeticRealization §§2.8, 3.13 and 3.15 | absent | unresolved | D01 |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9 and 5.13 | #9167, lines 258, 311, 465 | yes | registers, many(W); bundles, prod, capacity, cost, entropy readers; the mill, clauses (i), (iv), (v) |
| 5.21 | InterpolationAtRetainedPlaces §6.21 | #9373, line 748 | yes | (a): orePi |
| 5.21 | InterpolationAtRetainedPlacesPartII §§1.8 and 5.29 | #9347, lines 208, 657 | yes | playhouses; adverts, Fit |
| 5.21 | InterpolationAtRetainedPlacesPartII §1.7 | #9347, line 190 | yes | notes, Sharp (for the Checks only) |
| 5.21 | HyperfiniteLengthCategories §2.5 | design, §2.5 | yes | transfer |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6 and 5.13 | #9167, lines 181, 212, 465 | yes | inputs, d = 1/l; good worlds and evaluation; the mill, clauses (i), (iv), (v) |
| 5.22 | SimultaneousArithmeticRealization §§2.9 and 3.13 | absent | unresolved | D01 |
| 5.22 | HyperfiniteLengthCategoriesPartII §1.2 | design, §1.2 | yes | the horizon and the scales |
| 5.23 | RestrictionSpacesOfStations §§5.17 and 5.18 | #9131, lines 579, 603 | yes | reduction data and gauges; the reduction laws |
| 5.23 | HyperfiniteLengthCategoriesPartIII §2.7 | design, §2.7 | yes | rank–nullity for zones |
| 5.24 | GlobalAndLocalRegisters §5.13 | #9167, line 465 | yes | the mill, clauses (i), (iv), (v) |
| 5.24 | RestrictionSpacesOfStations §5.17 | #9131, line 579 | yes | reduction data and gauges |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4 and 3.8 | #9230, lines 137, 269 | yes | motors, chassis, liners, sheets; SectionPage |
| 5.24 | InterpolationAtRetainedPlacesPartII §§1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33 and 5.34 | #9347, lines 70, 99, 208, 222, 386, 639, 657, 744, 766 | yes | views, soundstages; sceneries; playhouses; the canopy; flyers, Print; OffBook; adverts, Fit; cards, cubes, carts; keys |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | #8415, lines 335, 373 | yes | PrismAPI; PrismAPI holds |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | design, §2.6 | yes | residue field |

- Changed passages: 28 lines replaced by 28, in `README.md` only (the Conventions paragraph on suppliers, 22 needs lines, the five Dependencies paragraphs); the Dependencies ids agree with the supplier-contract entries of the five roadmaps (HyperfiniteLengthCategories §§2.5, 3.6, 4.12; Part II §§1.2, 2.6, 5.14; Part III §§2.4, 2.7, 2.22, 3.9–3.13, 3.23, 4.15, 4.17; Part V §1.2; SimultaneousArithmeticRealization §§1.2, 2.7–2.10, 3.13–3.15, 4.16, 4.17).
- Suppliers: 18 section headings of the four HyperfiniteLengthCategories designs confirmed, and four clauses of Part III (§3.9(c), §3.11(b) and (d), §3.12(a)) read against the route of 2.29; SimultaneousArithmeticRealization looked for again on main, among the open heads, in the merge order and on the board (a filed text and design-review reports, no accepted design). The two suppliers whose heads moved since the previous review (InterpolationAtRetainedPlaces, ObstructionToMixingPartII) keep the cited sections under the same titles.
- Automatic checks: the text scanners, the dependency check, the section check, the supplier-gap check and the targeted build all passed at this head; the dependency and section checks were run again, output below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/Suggested.lean` exits 0 with no message; 0 declarations, so no binder, padding or one-tactic test has a subject.
- Diff: nothing outside the folder; no fingerprint of a unit on main changes (the roadmap is new); `metadata.toml` unchanged, `topic = "math.NT"`, `core = true`.
- The pull request's text: read against this head; its Dependencies paragraph describes the needs lines and Dependencies paragraphs as they now are, and its validation sentence agrees with the checks run here (0 problems, 0 findings).
- Filed text: 22 sections compared (the sections whose needs lines changed, changed passages only; the change moves citations and alters no cited id, statement or status of the filed text, board issue 41810); departures: none.

Dependency check output:

```text
depcheck: 168 roadmaps, 950 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ObstructionToMixingPartII (#9331 at d6a9503); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read InterpolationAtRetainedPlaces (#9373, its cited section headings); nothing shared. The diff adds no section, target or object, so the ownership comparison with InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartII and RestrictionSpacesOfStationsPartIII stands as in the earlier reviews; no open pull request changes this roadmap or drops an id it cites, and the list of closest roadmaps on main is empty.

Source independence: changed passages only; the 28 changed lines are citations of roadmap sections and one sentence of convention, and hold no prose taken from a source, 0 passages shared; no layer added, removed or reordered, so the arrangement was not compared again (largest share OAI26lib, as in the earlier reviews).

Research link: the README links these constructions through Parts IV–V to interpolation at retained places. OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2.6, uses interpolation and entropy bounds in its Tate–Shafarevich programme; OAI26BSD Proposition 3.43 uses the coefficient-field construction in its rank programme. These are the unrefereed sources covered by the maintainer's decision.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers published-mathematics and importance/fit tests for the OpenAI formal collection. Its Rehearsal.lean (premiere), Mortality.lean (low_strict) and Arrow action declarations carry the headlines. The field is arithmetic mathematics; lowest inputs are native matrix algebra. OAI26TSF/OAI26BSD are OpenAI preprints, not refereed venues; neither author nor repository owner matches CBirkbeck.

## Not verifiable

- SimultaneousArithmeticRealization's sections: no README on main, at an open head or as an accepted design; its 25 citations in the Dependencies paragraphs could not be read against a text (D01).
- The four HyperfiniteLengthCategories suppliers were read as accepted designs on the board, not as roadmap folders: none is on main or in an open pull request.

## Source issues

- none

## For the human reviewers

- none
