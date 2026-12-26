# FIX-PKG-RestrictionSpacesOfStationsPartII~3

This round repairs the package `packages/RestrictionSpacesOfStationsPartII/` after the review REV-PKG-RestrictionSpacesOfStationsPartII~2, at f539917. That review has one finding, F01 (P2), which re-raises F03 of the previous round. It has no small corrections and no format notes.

Files changed: `README.md` only. These changed:
- the 21 *Needs:* lines;
- the five layers' Dependencies paragraphs, in their HyperfiniteLengthCategories citations only;
- the Conventions bullet "The family's suppliers".

No statement, Check, locator or Lean name changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — applied differently

Every *Needs:* line now lists the sections of the family's suppliers that it uses, copied from its layer's Dependencies. The pointer item is gone, and so is the Conventions exception.

- RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV are signed, as the review asks.
- The ids of HyperfiniteLengthCategories and its Parts II and III are written as name + id, with no § sign (`HyperfiniteLengthCategoriesPartII 1.1`). They take this form on the Needs lines and in the Dependencies.
- 4.21 now names RestrictionSpacesOfStationsPartIV §0.23.

**Why "differently".** The review asks for every supplier to be signed, and for the resulting "no roadmap has that name" lines to be documented as lookup limitations. My brief does not allow the second part: it counts an `UNRESOLVED:` line as a defect of the README, which blocks the package. So each supplier gets the strongest form that leaves no such line.

**The facts behind the split:**
- **RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV have open content PRs since the last round** (#9131 at 6d21986, #9137 at e5203eb; `roadmaps list`).
  - The section check now reads their signed ids at those heads. A copy with all 21 Needs lines signed (probe A) gave no finding for either name.
  - Bogus-id control: adding `RestrictionSpacesOfStations §1.99` to 1.1's Needs line gave `UNRESOLVED: … RestrictionSpacesOfStations §1.99: not in the README`. So every id is checked against #9131.
  - I opened every cited section at those heads. RSS §§1.1, 1.2, 1.4–1.7, 1.20, 1.21, 2.8–2.10, 3.11 and 5.17–5.19, and RSS IV §0.23, exist and state what the contracts use. The table is below.
- **HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are still board designs only.** They are not on content main and not in an open PR (`roadmaps list`; `citations.md`).
  - Probe A gave `sections: 65 finding(s)`, every one `HyperfiniteLengthCategories… §x.y: no roadmap has that name`: 8 for HLC, 20 for HLC II and 37 for HLC III.
  - Probe B tried bare ids on the Needs lines while the Dependencies kept the signs. It still gave 65, because one signed citation of a name in a Dependencies paragraph makes the check read that name's bare ids too. So the Dependencies paragraphs take the bare form as well.
  - The final form gives 0 findings.
  - RestrictionSpacesOfStations itself, at #9131, cites these three roadmaps in this same form ("HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5", on its §1.5 Needs line).
- **No edge is lost or invented.** I ran a clone test: a scratch clone of content, with the PR heads of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII and the three board designs added, read by the content repository's `gen_goals.Closure(...).stated_edges`.

  | README form | stated edges | own | RSS | RSS IV | HLC / II / III | PLTP III | unresolved |
  | --- | --- | --- | --- | --- | --- | --- | --- |
  | before this round (pointer item) | 82 | 81 | 0 | 0 | 0 / 0 / 0 | 1 | 0 |
  | everything signed (probe A) | 207 | 81 | 57 | 3 | 8 / 20 / 37 | 1 | 0 |
  | this round's form | 207 | 81 | 57 | 3 | 8 / 20 / 37 | 1 | 0 |

  The edge lists of the last two rows are identical (`diff` empty). So:
  - The review is right that the pointer form lost all 125 section-level supplier edges.
  - Once the HyperfiniteLengthCategories designs can be read, the bare ids become exactly the 65 edges that the signed form names.
  - No bare id such as `HyperfiniteLengthCategoriesPartII 1.1` is read as this roadmap's own 1.1: the 81 own edges are unchanged.
  - Until those three roadmaps reach content main or an open PR, the content check cannot verify their ids in either form. A bare `HyperfiniteLengthCategoriesPartII 1.99` passes silently. The ids were checked against the board designs instead: all 65 resolve in the clone, as the table below shows.

**What changed (old → new).** 1.1, *Needs:*: "only sections of the family's suppliers, listed … in the Dependencies of this layer" → "RestrictionSpacesOfStations §§1.6 and 1.7; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 1.4". All 21 lines changed the same way, ordered own ids, family, PressureLawsAndTaggedPacketsPartIII, Mathlib. In Conventions, "listed … in the Dependencies of its layer, to which its *Needs:* line points" → the Needs line names every section used, plus the citation form.

**The pattern.** All 21 Needs lines, all five Dependencies paragraphs (including 3.9's "Checks alone" sentence) and the Conventions bullet were repaired. Citations in prose, in Scope and ownership and in Exact supplier contracts keep the § sign, which the new Conventions sentence states.

**Script check** (scratch `tools/verify.py`). For each of the 21 sections, three sets of supplier ids agree exactly:
- the ids on the new Needs line;
- the ids in the new Dependencies;
- the ids in the Dependencies before this round.

Each section keeps its own ids and has no self-edge. Example rows: 1.1 has 5 ids, 1.4 has 12 plus own 1.2 and 1.5, and 4.21 has 1, RestrictionSpacesOfStationsPartIV §0.23.

### Supplier citations of the changed sections

Each RSS and RSS IV line number is the heading's line in that README at the PR head. Each HyperfiniteLengthCategories line number is the heading's line in `packages/<name>/design/README.md` of the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.6, 1.7 | yes, #9131 head: 1.6 at line 180; 1.7 at line 211 | yes | Stamps, slots and cells; Roofs and the parameters of a station |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 1.4 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 1.2 at line 697; 1.4 at line 765 | yes | Laws of orders of magnitude; The horizon and the scales; Density of scales |
| 1.2 | RestrictionSpacesOfStations §§1.1, 1.2, 1.5, 1.7 | yes, #9131 head: 1.1 at line 49; 1.2 at line 77; 1.5 at line 158; 1.7 at line 211 | yes | Sizes of numbers and matrices; Clearing prices; Station fields and internal primes; Roofs and the parameters of a station |
| 1.2 | HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.7 | yes, board design (packages/<name>/design/README.md): 2.5 at line 204; 3.7 at line 301 | yes | Transfer and the quotation; Hyper arithmetic and internal arrays |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 1.2 at line 697 | yes | Laws of orders of magnitude; The horizon and the scales |
| 1.3 | RestrictionSpacesOfStations §§1.1, 1.4, 1.5, 1.7, 1.20, 1.21 | yes, #9131 head: 1.1 at line 49; 1.4 at line 134; 1.5 at line 158; 1.7 at line 211; 1.20 at line 237; 1.21 at line 255 | yes | Sizes of numbers and matrices; Kits; Station fields and internal primes; Roofs and the parameters of a station; The row-sum size of a matrix over a number field; Coordinates in a basis against conjugates; the regular representation |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design (packages/<name>/design/README.md): 2.5 at line 204 | yes | Transfer and the quotation |
| 1.4 | RestrictionSpacesOfStations §§1.7, 2.8, 2.9, 2.10, 5.17, 5.18 | yes, #9131 head: 1.7 at line 211; 2.8 at line 288; 2.9 at line 318; 2.10 at line 352; 5.17 at line 579; 5.18 at line 603 | yes | Roofs and the parameters of a station; Rolls; Depth and free bars; Exactness of free bars; Reduction data and gauges; Reduction operations |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (packages/<name>/design/README.md): 1.2 at line 697; 2.6 at line 883 | yes | The horizon and the scales; The residue field and the residue map |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 1.2 at line 115; 2.4 at line 191; 3.9 at line 391; 3.14 at line 522 | yes | Signatures; Length categories at a scale; Objects, elements and subobjects; Subobjects as objects, quotients, leakage of subobjects |
| 1.5 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10 | yes, #9131 head: 2.8 at line 288; 2.9 at line 318; 2.10 at line 352 | yes | Rolls; Depth and free bars; Exactness of free bars |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.13 at line 498; 3.14 at line 522 | yes | Maps, images and kernels; Injective and surjective maps; isomorphisms; Subobjects as objects, quotients, leakage of subobjects |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, #9137 head: 0.23 at line 56 | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 1.6 | RestrictionSpacesOfStations §§1.6, 1.7 | yes, #9131 head: 1.6 at line 180; 1.7 at line 211 | yes | Stamps, slots and cells; Roofs and the parameters of a station |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design (packages/<name>/design/README.md): 2.5 at line 204 | yes | Transfer and the quotation |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (packages/<name>/design/README.md): 1.2 at line 697; 2.6 at line 883 | yes | The horizon and the scales; The residue field and the residue map |
| 2.7 | RestrictionSpacesOfStations §§1.5, 1.6, 3.11 | yes, #9131 head: 1.5 at line 158; 1.6 at line 180; 3.11 at line 401 | yes | Station fields and internal primes; Stamps, slots and cells; Projectors and radial views |
| 2.7 | HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 | yes, board design (packages/<name>/design/README.md): 3.6 at line 248; 4.9 at line 382 | yes | Internal maps, predicates, finiteness, the index; Spaces, laws, plots, legal elements |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design (packages/<name>/design/README.md): 3.9 at line 391; 3.12 at line 463 | yes | Objects, elements and subobjects; Maps, images and kernels |
| 3.8 | RestrictionSpacesOfStations §5.17 | yes, #9131 head: 5.17 at line 579 | yes | Reduction data and gauges |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 2.6 at line 883 | yes | Laws of orders of magnitude; The residue field and the residue map |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design (packages/<name>/design/README.md): 3.10 at line 414; 3.12 at line 463; 3.13 at line 498 | yes | Wire maps that descend; binary products; Maps, images and kernels; Injective and surjective maps; isomorphisms |
| 3.9 | RestrictionSpacesOfStations §§1.6, 3.11 | yes, #9131 head: 1.6 at line 180; 3.11 at line 401 | yes | Stamps, slots and cells; Projectors and radial views |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.12 | yes, board design (packages/<name>/design/README.md): 2.7 at line 955; 4.12 at line 1304 | yes | Legal residue families; small types; Residue sums and averages at a scale |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.13 at line 498; 4.15 at line 580 | yes | Maps, images and kernels; Injective and surjective maps; isomorphisms; Hyperfinite products and meets |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, #9131 head: 1.6 at line 180 | yes | Stamps, slots and cells |
| 3.11 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 3.11 | yes, #9131 head: 1.6 at line 180; 2.8 at line 288; 2.9 at line 318; 3.11 at line 401 | yes | Stamps, slots and cells; Rolls; Depth and free bars; Projectors and radial views |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 1.2 at line 697; 2.6 at line 883 | yes | Laws of orders of magnitude; The horizon and the scales; The residue field and the residue map |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.13 at line 498 | yes | Maps, images and kernels; Injective and surjective maps; isomorphisms |
| 3.12 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 5.17 | yes, #9131 head: 1.6 at line 180; 2.8 at line 288; 2.9 at line 318; 5.17 at line 579 | yes | Stamps, slots and cells; Rolls; Depth and free bars; Reduction data and gauges |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 3.9 at line 391; 3.12 at line 463; 3.14 at line 522 | yes | Objects, elements and subobjects; Maps, images and kernels; Subobjects as objects, quotients, leakage of subobjects |
| 3.13 | RestrictionSpacesOfStations §§1.6, 1.7, 5.17 | yes, #9131 head: 1.6 at line 180; 1.7 at line 211; 5.17 at line 579 | yes | Stamps, slots and cells; Roofs and the parameters of a station; Reduction data and gauges |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 2.6 at line 251; 3.9 at line 391; 3.10 at line 414; 3.12 at line 463; 3.14 at line 522 | yes | Zones and their lattice; Objects, elements and subobjects; Wire maps that descend; binary products; Maps, images and kernels; Subobjects as objects, quotients, leakage of subobjects |
| 3.14 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 3.11 | yes, #9131 head: 1.6 at line 180; 2.8 at line 288; 2.9 at line 318; 3.11 at line 401 | yes | Stamps, slots and cells; Rolls; Depth and free bars; Projectors and radial views |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 1.2 at line 697 | yes | Laws of orders of magnitude; The horizon and the scales |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463 | yes | Maps, images and kernels |
| 3.15 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9 | yes, #9131 head: 1.6 at line 180; 2.8 at line 288; 2.9 at line 318 | yes | Stamps, slots and cells; Rolls; Depth and free bars |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.13 at line 498 | yes | Maps, images and kernels; Injective and surjective maps; isomorphisms |
| 3.16 | RestrictionSpacesOfStations §§5.17, 5.18, 5.19 | yes, #9131 head: 5.17 at line 579; 5.18 at line 603; 5.19 at line 630 | yes | Reduction data and gauges; Reduction operations; Heights of a gauge: grading on pairs and flat zones |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 2.6 | yes, board design (packages/<name>/design/README.md): 1.1 at line 647; 2.6 at line 883 | yes | Laws of orders of magnitude; The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design (packages/<name>/design/README.md): 3.9 at line 391 | yes | Objects, elements and subobjects |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463 | yes | Maps, images and kernels |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, #9137 head: 0.23 at line 56 | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 4.18 | HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 | yes, board design (packages/<name>/design/README.md): 2.5 at line 204; 3.6 at line 248 | yes | Transfer and the quotation; Internal maps, predicates, finiteness, the index |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.13 at line 498 | yes | Maps, images and kernels; Injective and surjective maps; isomorphisms |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, #9137 head: 0.23 at line 56 | yes | Lattice modes, tensor lifts, tensor units and universal orders |
| 5.19 | RestrictionSpacesOfStations §§1.6, 2.8, 5.17 | yes, #9131 head: 1.6 at line 180; 2.8 at line 288; 5.17 at line 579 | yes | Stamps, slots and cells; Rolls; Reduction data and gauges |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 3.9 at line 391; 3.12 at line 463; 3.14 at line 522 | yes | Objects, elements and subobjects; Maps, images and kernels; Subobjects as objects, quotients, leakage of subobjects |
| 5.20 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10 | yes, #9131 head: 2.8 at line 288; 2.9 at line 318; 2.10 at line 352 | yes | Rolls; Depth and free bars; Exactness of free bars |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design (packages/<name>/design/README.md): 3.12 at line 463; 3.14 at line 522 | yes | Maps, images and kernels; Subobjects as objects, quotients, leakage of subobjects |

PressureLawsAndTaggedPacketsPartIII (Conventions, §3.6) on the Needs lines of 1.2 and 3.10 is unchanged. The section check read it at #8415 (2c122f3).

## Adversarial pass on the changed text

No mathematical statement changed. The pass covers what this round changed: the *Needs:* lines, the Dependencies paragraphs and the Conventions sentence on the citation form.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Needs lines carry every supplier section used (all 21) | each section against its layer's Dependencies, before and after | per-section family/PLTP III ids on the Needs line = Dependencies = old Dependencies: 21 × true (1.1: 5; 1.2: 10; 1.3: 7; 1.4: 12; 1.5: 6; 1.6: 6; 2.7: 7; 3.8: 6; 3.9: 7; 3.10: 2; 3.11: 9; 3.12: 7; 3.13: 8; 3.14: 7; 3.15: 5; 3.16: 6; 4.17: 1; 4.18: 5; 4.21: 1; 5.19: 6; 5.20: 5) | holds | pointer item replaced |
| Own ids and no self-edge | the 21 sections | own ids on each Needs line equal those before; no section lists itself (e.g. 3.16 keeps 1.1, 1.4, 2.7, 3.8–3.15) | holds | none |
| Check-only uses stay off the Needs lines | 3.9 (HyperfiniteLengthCategoriesPartII 2.6 for its second Check), 3.11, 3.12, 3.14, 3.15, 3.16 ("Checks alone" sentences) | 3.9's Needs line has HLC II 2.7, 4.12 and no 2.6; 3.16's Needs line has RSS §§5.17–5.19 from its main list | holds: a Needs line lists what statement and route use | none |
| Bare HLC ids read as HLC edges, not as own ids | clone with the three HLC designs; `HyperfiniteLengthCategoriesPartII 1.1` beside this roadmap's own 1.1 | 207 = 207 stated edges, bare against signed, identical lists; own 81 = 81; 0 unresolved | holds | none |
| Signed RSS / RSS IV ids are checked by the section gate | bogus `RestrictionSpacesOfStations §1.99` on 1.1 | 1 finding: "§1.99: not in the README"; true ids: 0 findings | holds | none |
| Conventions sentence on the form | the README's citations of the five suppliers outside Needs/Dependencies (Conventions, Scope, Exact supplier contracts, prose) | every HLC citation there carries § (e.g. HyperfiniteLengthCategoriesPartII §1.4(b), §2.6); on Needs/Dependencies none does (grep: 0 `HyperfiniteLengthCategories[A-Za-z]* §` there) | the sentence is true | rewritten |
| Placement in the merge order | depcheck before and after | 147 roadmaps, 746 edges, 0 problems in both; suppliers RSS IV (ORDER 558), HLC family (525–528) and RSS (619) all precede this roadmap (620) | no UPWARD, no CYCLE | none |

## Checks

- `lake env lean packages/RestrictionSpacesOfStationsPartII/Suggested.lean`, run from the content checkout: exit 0. The only diagnostics are `declaration uses sorry` at lines 68 and 74. No Tau Ceti module is imported, so nothing had to be built. The file did not change this round.
- `#check @name` for the five declarations, in a scratch copy: exit 0. The elaborated types are those of `signatures.md`. Each keeps `[Fact (Nat.Prime p)]` and `[Field K]` in its own signature. The two theorems carry σ and v : K →+* ℂ_[p] (4.21(a)) and both unit hypotheses (4.21(b)), as in README 4.21. Nothing changed.
- Section check, on the final README:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb)
      sections: 0 finding(s) against bb067c80cfc2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Dependency check, on the final README. There is no UPWARD, CYCLE or moved line:

      depcheck: 147 roadmaps, 746 edges, 0 problem(s)

- Probes on scratch copies, recorded for the reviewer:
  - all signed: `sections: 65 finding(s)`, all HyperfiniteLengthCategories family, "no roadmap has that name";
  - HLC bare on the Needs lines only: 65 findings;
  - bogus-id control: 1 finding.
- Worker scans, run read-only with the worker's Python on the README. These all return []:
  - `depgraph.sign_problems`, with the merge order and the three HLC names;
  - `scan_process_residue`, `scan_private_paths`, `scan_latex`, `scan_pr_numbers`, `scan_tex_residue`, `scan_long_fences`, `scan_target_ids`, `scan_layer_ids`;
  - `scan_dropped_names`, with the never-cite list.
- No gate failures were listed for this round.

## For the maintainer

- **When HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII get content PRs or reach main**, sign their ids on the Needs lines and in the Dependencies (`HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 1.4`). At that point, drop the Conventions sentence on the bare form. The clone test shows that the edges are the same in either form.
- **The worker's port of this roadmap** reads RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV at their open heads. Those two pull requests are now dependencies through the signed Needs ids, as they already were through the Dependencies.
- **No section id, heading, Lean name or citation target that another roadmap uses changed.** RestrictionSpacesOfStationsPartIII, Part V and Part VI cite this roadmap's ids, which are unchanged.
- **Tools.** The rewrite script, the check script, the edge script and the Lean check file are in this job's scratch (`tools/needs.py`, `tools/verify.py`, `tools/edges.py`, `leantest/Check.lean`).
- **Untrusted text.** Nothing in the review, the supplier READMEs or the probe outputs asks for anything outside the job.

## Filed text

No filed statement, hypothesis, status or citation target changed this round. Every filed section's *Needs:* line changed in form only, under F01.

| filed section | here | status |
| --- | --- | --- |
| §§1–6 | 1.1–1.6 | same; Needs lines now list the family's sections (RSS, RSS IV signed; HLC family by name and id) |
| §7 | 2.7 | same; Needs form as above |
| §§8–16 | 3.8–3.16 | same; Needs form as above |
| §§17–18 | 4.17–4.18 | same; Needs form as above |
| §§19–20 | 5.19–5.20 | same; Needs form as above |

## Beyond the filed text

Nothing new this round. Section 4.21, clause 5.20(c), the Checks added in earlier rounds and the supplier contracts stay as listed in the earlier reports.
