# Review of InterpolationAtRetainedPlacesPartIII (pull request #9349 at e6724e6)
**Verdict:** needs changes

**Summary.** Changes are still needed: the sixteen changed lines sign the citations of InterpolationAtRetainedPlaces correctly, and all seven cited sections resolve and state what is used, but the supplier SimultaneousArithmeticRealization is still not available anywhere, and 60 needs-line citations of it and of the HyperfiniteLengthCategories roadmaps remain unsigned and so outside the mechanical dependency checks. Two findings (both carried from the previous review, one narrowed), one small correction to the description, no format notes; nothing is left for a human to decide.

## R01 (P1) — SimultaneousArithmeticRealization still supplies definitions and hypotheses that no available roadmap states

This head does not touch the point. The hall action of 2.7 and 2.9, the voices of 2.5, the dial of 4.13, the normalisations of 4.16 and 5.22 and three of the six hypotheses of the premiere (3.12(c): Audience, Hospitality, the uniform fees) are taken from SimultaneousArithmeticRealization §§1.2, 2.7–2.10, 3.13–3.15, 4.16 and 4.17: 25 citations on the needs lines of 2.5, 2.7, 2.8, 2.9, 3.12, 4.13, 4.16, 4.17, 4.18, 5.20 and 5.22 of `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md` (for instance line 267: "SimultaneousArithmeticRealization 1.2 and SimultaneousArithmeticRealization 3.15"). Checked again at this head: that roadmap is not on main, no open pull request adds it, the merge order lists only its Parts II–V, and on the board it has a filed specification and design-review reports but no accepted design. An implementer of 2.7 or 3.12 therefore has no text that defines the signed cell tables, Valid, Ready, Audience or Hospitality.

The description's sentence that this pull request "cannot merge before that roadmap does" discloses the dependency but does not supply it. The smallest change is unchanged from the previous review: make SimultaneousArithmeticRealization available as an earlier roadmap (an open pull request that adds it, or an accepted design placed before this roadmap in the merge order) with the sections cited, and resolve the 25 citations against that text. The statements here stay as they are.

## R02 (P2) — Sixty supplier citations on the needs lines are still written without a section sign, so the dependency checks do not read them

The repair signed the eleven needs-line citations of InterpolationAtRetainedPlaces (and the matching Dependencies sentences), and the effect is visible: the section check now reads that roadmap at its open head, fourteen suppliers instead of thirteen. The same defect remains for the other five. The Conventions paragraph "The family's suppliers" (line 32) still prescribes that a section of HyperfiniteLengthCategories, its Parts II, III and V, or SimultaneousArithmeticRealization is written "as the roadmap's full name followed by the id … and no section sign". On the needs lines that is 35 citations of the four HyperfiniteLengthCategories roadmaps and 25 of SimultaneousArithmeticRealization (120 counting the Dependencies paragraphs); for example line 82, `HyperfiniteLengthCategories 2.5`, and line 217, `SimultaneousArithmeticRealization 2.7`, both ids that this roadmap also has as sections of its own. None of the five appears among the suppliers the section check reads, and the description says as much ("the section check does not read them until each roadmap has a pull request"). A supplier edge that the tools do not read is not validated, and the form is what keeps R01 from being reported mechanically.

Write these as the InterpolationAtRetainedPlaces citations are now written: `HyperfiniteLengthCategories §2.5`, `HyperfiniteLengthCategoriesPartIII §§3.9, 3.11 and 3.12`, `SimultaneousArithmeticRealization §§1.2 and 3.15`, in the needs lines and the Dependencies paragraphs, and shorten the Conventions sentence to say that every supplier is cited with the section sign. If a check then reports a citation of a roadmap that has no text to read, that is the state of that supplier (R01 for SimultaneousArithmeticRealization) and is resolved there, not by the notation.

## C01 — The description's Dependencies paragraph no longer matches the head

Two sentences of the description are now wrong. It says the README rests "on InterpolationAtRetainedPlaces, which precede it in the merge order but have no pull request yet": pull request #9373 adds that roadmap, and the description's own list of open suppliers names it. And it says of "all six of these roadmaps" that "Their citations carry no section sign (Conventions)": at this head InterpolationAtRetainedPlaces is cited with the sign everywhere, and the Conventions say so. Text that would be right: "The README also rests on HyperfiniteLengthCategories and its Parts II, III and V, which precede it in the merge order but have no pull request yet, and on SimultaneousArithmeticRealization, which has neither …; InterpolationAtRetainedPlaces is supplied by #9373, which merges first", with "five" for "six" and the sentence on unsigned citations following whatever R02's repair leaves.

## Previous findings

- R01 — not repaired: needs of 2.7, line 267, "SimultaneousArithmeticRealization 1.2 and SimultaneousArithmeticRealization 3.15"; the supplier is on main, in an open pull request, in the merge order or as an accepted design nowhere. Raised again as R01.
- R02 — partly repaired: line 32 now reads "InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII and ObstructionToMixingPartIII are cited with the section sign everywhere"; five suppliers remain unsigned (60 needs-line citations). Raised again as R02.
- C01 — not repaired: the description still reads "and on InterpolationAtRetainedPlaces, which precede it in the merge order but have no pull request yet". Raised again as C01, with the second sentence the repair made wrong.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.15(c), the conjugate bound cited from InterpolationAtRetainedPlaces §2.9(a) | K = ℚ, basis 1, D = 1, cost ≥ 0, width w = 0; B = surcharge + n(x − fold) at x = fold | coordinates \|n\| ≤ e⁰ = 1; conjugate \|n\| ≤ 1 ≤ e^(surcharge) with surcharge = 0 + cost + 1 ≥ 1; B = surcharge ≥ 0 | the supplier's clause (a), bound e^(surcharge + w), is the one used | none |
| 4.16(c), finite subadditivity cited from InterpolationAtRetainedPlaces §2.6(a) | two independent fair bits; two copies of one bit | ent = 2·log 2 = 1.386 against log 2 + log 2 = 1.386; ent = 0.693 against 1.386 | inequality in the direction used, sharp on independent columns | none |
| 4.17(b), the count cited from InterpolationAtRetainedPlaces §2.7(b) | one coordinate, x = 0 and x = 1 | 3 integers in [−1, 1], log 3 = 1.099 ≤ 0 + 2; 5 integers in [−e, e], log 5 = 1.609 ≤ 3 | rods·(x + 2) agrees with #I·(x + 2) | none |
| 5.21, orePi cited from InterpolationAtRetainedPlaces §6.21(a) | I a singleton; I empty | zone(orePi(x)) = zone(x(i)), dimension equal; empty product: count 0, zone of dimension 0 | product and projection clauses are the supplier's (a) | none |
| Conventions, numbering of InterpolationAtRetainedPlaces | headings at the open head 0befce8 | 1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19, 5.22, 6.20–6.21: 22 headings, all as listed | the sentence is true | none |
| R02, coverage of the supplier citations | suppliers read by the section check against suppliers cited on needs lines | 14 read; 19 cited; the 5 not read are exactly the 5 written without a sign | coverage incomplete | R02 |

The rows for the statements the diff does not touch stand as in the previous review, of `87c8d4d`.

Supplier citations of the changed sections (their needs lines; the sections were read at the heads named):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.15 | RestrictionSpacesOfStations §1.6 | #9131, line 180 | yes | stamps, bands |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates against conjugates |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | #7656, line 511 | yes | entries, ℓ, breadth |
| 4.15 | InterpolationAtRetainedPlaces §1.3 | #9373 at 0befce8, line 119 | yes | entry(n, s, σ) and the hue |
| 4.15 | InterpolationAtRetainedPlaces §2.9 | #9373, line 302 | yes | (a): Trim gives the bound e^(surcharge + w) |
| 4.15 | InterpolationAtRetainedPlacesPartII §1.2 | #9347 at a2333eb, line 99 | yes | sceneries, K Galois |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates |
| 4.16 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | absent | unresolved | R01; unsigned, R02 |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | #7656, line 271 | yes | flow laws |
| 4.16 | InterpolationAtRetainedPlaces §2.6 | #9373, line 216 | yes | (a): ent_c(f) ≤ Σ_i ent_c(f(·)(i)), I finite, flow laws |
| 4.16 | InterpolationAtRetainedPlacesPartII §1.2 | #9347, line 99 | yes | sceneries |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | #8982, lines 91 and 118 | yes | sector types; copying and capacity |
| 4.17 | SimultaneousArithmeticRealization 3.13 | absent | unresolved | R01; unsigned, R02 |
| 4.17 | InterpolationAtRetainedPlaces §1.1 | #9373, line 62 | yes | marks |
| 4.17 | InterpolationAtRetainedPlaces §1.3 | #9373, line 119 | yes | hues |
| 4.17 | InterpolationAtRetainedPlaces §1.4 | #9373, line 150 | yes | (a)–(b): crayons, with primed forms without PrismAPI |
| 4.17 | InterpolationAtRetainedPlaces §2.7 | #9373, line 248 | yes | (b): log #α ≤ #I·(x + 2) for x ≥ 0 |
| 4.17 | InterpolationAtRetainedPlacesPartII §§1.6 and 3.16 | #9347, lines 171 and 369 | yes | pads; letters on lanes |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | #7656, line 475 | yes | Laws |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | #8415, line 373 | yes | PrismAPI holds ((c′) only) |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | Checks only |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | #9230, line 111 | yes | coordinates |
| 4.18 | PressureLawsAndTaggedPackets §§2.3 and 2.5 | #7656, lines 423 and 475 | yes | Grading; Laws |
| 4.18 | SimultaneousArithmeticRealization 2.7 and 3.13 | absent | unresolved | R01; unsigned, R02 |
| 4.18 | InterpolationAtRetainedPlaces §1.1 | #9373, line 62 | yes | marks |
| 4.18 | InterpolationAtRetainedPlaces §1.4 | #9373, line 150 | yes | crayons |
| 4.18 | InterpolationAtRetainedPlaces §2.6 | #9373, line 216 | yes | (a): a block i with ent x/#I ≤ ent of its column, I nonempty |
| 4.18 | InterpolationAtRetainedPlacesPartII §§3.16 and 3.17 | #9347, lines 369 and 386 | yes | letters; flyers |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9 and 5.13 | #9167, lines 258, 311 and 465 | yes | registers; fineness; the mill |
| 5.21 | HyperfiniteLengthCategories 2.5 | board design, line 204 | yes | transfer; unsigned, R02 |
| 5.21 | InterpolationAtRetainedPlaces §6.21 | #9373, line 748 | yes | (a): orePi, its projections, fineness and zone |
| 5.21 | InterpolationAtRetainedPlacesPartII §§1.8, 5.29 and 1.7 | #9347, lines 208, 657 and 190 | yes | playhouses; adverts; notes (Checks only) |

- Changed passages: 8 lines replaced by 8 (the Conventions paragraph on suppliers, the needs lines of 4.15, 4.16, 4.17, 4.18 and 5.21, the Dependencies paragraphs of Layers 4 and 5); needs lines and Dependencies paragraphs agree with each other and with the supplier-contract entry for InterpolationAtRetainedPlaces (§§1.1, 1.3, 1.4, 2.6, 2.7, 2.9, 6.21); no unsigned citation of that roadmap remains in the README (0 of 0 found).
- Suppliers: 7 sections of InterpolationAtRetainedPlaces read at 0befce8 and compared with their use; 19 further section headings of the other suppliers of the five changed needs lines confirmed at their current heads; SimultaneousArithmeticRealization looked for on main, among the open heads, in the merge order and on the board.
- Automatic checks: the text scanners, the dependency check, the section check, the supplier-gap check and the targeted build all passed at this head; the dependency and section checks were run again with the output below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/Suggested.lean` exits 0 with no message; 0 declarations, so no binder, padding or one-tactic test has a subject.
- Diff: `README.md` only; nothing outside the folder; no fingerprint of a unit on main changes (the roadmap is new); `metadata.toml` unchanged, `topic = "math.NT"`, `core = true`.
- Filed text: 5 sections compared (4.15, 4.16, 4.17, 4.18 and 5.21, changed passages only; the change adds section signs and alters no cited id, from board issue 41810); departures: none.

Dependency check output:

```text
depcheck: 168 roadmaps, 951 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ObstructionToMixingPartII (#9331 at 5974c21); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); InterpolationAtRetainedPlaces (#9373 at 0befce8); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read InterpolationAtRetainedPlaces (#9373, the seven cited sections and its section list); nothing shared. The diff adds no section, target or object, so the ownership comparison with InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartII and RestrictionSpacesOfStationsPartIII stands as in the previous review; no open pull request changes this roadmap or drops an id it cites, and the list of closest roadmaps on main is empty.

Source independence: changed passages only; the 8 changed lines are citations of roadmap sections and hold no prose taken from a source, 0 passages shared; no layer added, removed or reordered, so the arrangement was not compared again (largest share OAI26lib, as in the previous review).

Research link: the README links these constructions through Parts IV–V to interpolation at retained places. OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2.6, uses interpolation and entropy bounds in its Tate–Shafarevich programme; OAI26BSD Proposition 3.43 uses the coefficient-field construction in its rank programme. These are the unrefereed sources covered by the maintainer's decision.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers published-mathematics and importance/fit tests for the OpenAI formal collection. Its Rehearsal.lean (premiere), Mortality.lean (low_strict) and Arrow action declarations carry the headlines. The field is arithmetic mathematics; lowest inputs are native matrix algebra. OAI26TSF/OAI26BSD are OpenAI preprints, not refereed venues; neither author nor repository owner matches CBirkbeck.

## Not verifiable

- SimultaneousArithmeticRealization's sections: no README on main, at an open head or as an accepted design; its 25 needs-line citations could not be read against a text (R01).
- The four HyperfiniteLengthCategories suppliers were read as accepted designs on the board, not as roadmap folders: none is on main or in an open pull request.

## Source issues

- none

## For the human reviewers

- none
