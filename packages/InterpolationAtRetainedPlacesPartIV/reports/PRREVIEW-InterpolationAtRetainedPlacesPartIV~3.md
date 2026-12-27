# Review of InterpolationAtRetainedPlacesPartIV (pull request #9382 at d753df3)
**Verdict:** accepted

**Summary.** Accepted: the supplier-citation finding is repaired, and the 16-line change alters no mathematical statement. All four previous small corrections are also repaired; there are no remaining findings, small corrections or format notes. Nothing additional is referred to the human reviewers.

## Previous findings

- R01 — repaired: README lines 123, 568 and 824 cite InterpolationAtRetainedPlaces §2.6, §§1.4 and 2.6, and §4.15 with signs; lines 208, 678 and 947 agree; line 33 no longer exempts this supplier.
- C01 — repaired: the description names HyperfiniteLengthCategories and Parts II–III as prerequisites that must reach the repository, and explains the unchecked citations.
- C02 — repaired: the `roadmap-summary` block qualifies the three arithmetic end goals with “from named inputs”.
- C03 — repaired: the downstream-consumer paragraph, README line 951, no longer says Part V uses the lamps of 5.19; Part V's cited supplier list agrees.
- C04 — repaired: the description says the Lean file declares nothing and elaborates without warnings; both were verified.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), decoding in the affected section | One coordinate; k = 3, w = 0, x = −1 or 1; excluded boundary k = 2, x = −2 | 2e⁰ = 2 < 8; replay(7) = −1, replay(1) = 1. Boundary: replay(2) = 2 ≠ −2, 4 < 4 fails. | Equality holds within the strict bound; boundary excluded | Citation only |
| 4.15(c), tight differences in the affected sampled section | One coordinate, identity sing; k = 3, w = 0, f = 1, g = −1 | 2e = 5.436564 < 8; replay(1−7 mod 8) = 2 = 1−(−1); 2 ≤ e = 2.718282 | Difference and radius agree | Citation only |
| 5.23(a), notch splitting in the affected sampled section | Band (1, 2), thickness 1, notch 3/2; unit = 1 | μ_fore + μ_aft = log(3/2)+log(4/3) = 0.405465+0.287682 = 0.693147 = log 2 = μ_s | The dimensions on both sides agree | Citation only |

The rows for untouched statements stand as in the previous review of c078345.

Supplier citations of the three affected sections; each row is one cited id. “Design” means the existing board design, not a supplier available in the repository.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | InterpolationAtRetainedPlaces §2.6 | yes, open head | yes | (a): finite entropy subadditivity |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.16 | yes, open head | yes | songs and entry unit |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.17 | yes, open head | yes | Within, Timbre, recording and cap |
| 1.1 | InterpolationAtRetainedPlacesPartIII §5.20 | yes, open head | yes | finite panels, record and replay |
| 1.1 | InterpolationAtRetainedPlacesPartII §2.11 | yes, open head | yes | dial's n and k |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | contexts and entropy |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes, open head | yes | Laws |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (f): entropy under composition |
| 4.15 | InterpolationAtRetainedPlaces §1.4 | yes, open head | yes | spectrum wires, spray and matrix action |
| 4.15 | InterpolationAtRetainedPlaces §2.6 | yes, open head | yes | (a): finite entropy subadditivity |
| 4.15 | InterpolationAtRetainedPlacesPartII §3.17 | yes, open head | yes | flyers, Print and tix |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.15 | yes, open head | yes | Reach and Soft |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.16 | yes, open head | yes | (d): quiet-song bound |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.17 | yes, open head | yes | sing, drive and shade laws |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.18 | yes, open head | yes | Curtained, release and flicker |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.20 | yes, open head | yes | hear, spools and tuner |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.21 | yes, open head | yes | path notation and run specialisation |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes, open head | yes | Projects and bundles |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | desks, H and Vanish |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes, open head | yes | WAPI |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes, open head | yes | Laws |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | PrismAPI |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (f): composition and entropy bounds |
| 5.23 | InterpolationAtRetainedPlaces §4.15 | yes, open head | yes | wise systems and all dial laws used |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.28 | yes, open head | yes | OffBook and run parameters |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.33 | yes, open head | yes | CheapB implies Handy; live/plus slots are Spot |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | restrictions, apartness and additive fine length |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | nine SectionPage clauses |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | thirteen ColdPage clauses |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a): three PlusPage clauses |
| 5.23 | HyperfiniteLengthCategories 4.9 | design only | yes, in design | legality and its calculus; unchanged citation |
| 5.23 | HyperfiniteLengthCategories 4.10 | design only | yes, in design | legal internal families; unchanged citation |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes, open head | yes | WAPI |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | PrismAPI |

- Source locators: 3 affected sections checked against 7 OAI26lib files at 25d68c0: Sec/Headroom.lean and Bl/StageRight.lean, Wash.lean, Groove.lean, Headset.lean, ExitMusic.lean, Jazz.lean; the seeded sample intersects at 4.15 and 5.23.
- Library declarations: 1 reopened, `ZMod.valMinAbs_spec`, Mathlib/Data/ZMod/ValMinAbs.lean:82; its interval is (−n, n] for twice the representative.
- Supplier citations: 35 occurrences, 27 distinct sections; 25 resolved at open heads, 2 in the unchanged HyperfiniteLengthCategories design. Part V's direct uses match the corrected consumer paragraph.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency and section outputs appear below.
- Elaboration: `lake env lean` on Suggested.lean exited 0 with no output; targeted `lake build TauCetiRoadmap.InterpolationAtRetainedPlacesPartIV.Suggested` completed successfully (2570 jobs). There are 0 declarations, hence no signature or one-tactic probe.
- Filed text: 3 sections compared, §§1, 15 and 23 of board issue 41811; departures: none. Their statements, statuses and supplier ownership are unchanged; no new material beyond the filed text in this diff.
- Pull request text: title, description and `roadmap-summary` match this head; all four earlier corrections repaired. No outside-folder changes, new headings, targets, sources or fingerprint records; `core = true` remains present.

Independent check output:

```text
depcheck: 166 roadmaps, 943 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: InterpolationAtRetainedPlaces (#9373 at 88480e4); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); GlobalAndLocalRegisters (#9167 at 6b5bb27); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
sections: 0 finding(s) against c76a4b3c12e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read the scopes of InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV and RestrictionSpacesOfStationsPartIII. The base owns spectrum wires, finite entropy subadditivity and wise systems; Part III owns the contracts, Part IV their proofs, Part V their application. RestrictionSpacesOfStationsPartIII takes the pages as hypotheses. This diff creates no shared ownership.

Source independence: changed passages only; eight replacement lines inspected, with no new source-derived prose or reuse. Three affected sections compared with one source, OAI26lib (seven files), with no copying introduced. OAI26lib occurs in 28 of 28 Locators paragraphs. No layer changed order or scope; the previous contents comparison stands.
Research link: Layers 2 and 5 prove the two contracts that InterpolationAtRetainedPlacesPartV's form of interpolation at all retained places (OAI26TSF Theorem 15.1, p. 399; OpenAI, 2026) takes as fields; that preprint uses the theorem toward finiteness of Tate–Shafarevich groups. Rests on the README's Summary and OAI26TSF §15, not on refereed literature.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, Ambient/Sections and Ambient/Blues, 31 files read) and OAI26TSF, both unrefereed; field: number theory; no cited author or owner matches CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories and Parts II–III still have no supplier text on main or in an open pull request; the affected §5.23 citations were checked against the board design, not repository sections. This limitation is unchanged from c078345.
- OAI26lib was read as text, not built; its proof status was not independently certified by elaborating that development.

## Source issues

- none

## For the human reviewers

- none
