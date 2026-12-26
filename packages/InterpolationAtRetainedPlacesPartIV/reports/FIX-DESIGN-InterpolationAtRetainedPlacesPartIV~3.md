# Repair report: FIX-DESIGN-InterpolationAtRetainedPlacesPartIV~3

Review settled: REV-DESIGN-InterpolationAtRetainedPlacesPartIV~2, of `9a4306b`. It raises one finding (F01, P2), one small correction (C01) and no format notes. Its section for the human reviewers (the admission of InterpolationAtRetainedPlaces and its Parts II and III) lists no finding, so nothing was changed for it.

Files changed:
- `packages/InterpolationAtRetainedPlacesPartIV/design/README.md`: 147 lines. 144 of them change only by an added `§` or `§§`; three change in wording (the Conventions lines 33 and 38, and the locator line of 2.5).
- `packages/InterpolationAtRetainedPlacesPartIV/design/plan.json`: 8 lines. Signs in prose fields, and 2.5's locator.
- `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — applied

Old → new: every citation of InterpolationAtRetainedPlaces, its Parts II and III, and HyperfiniteLengthCategories and its Parts II and III now carries the section sign. That is 459 citations, three of them lists that take `§§`, for example `HyperfiniteLengthCategoriesPartIII §2.7`. The Conventions exception for the bare form is replaced by: "These roadmaps, like every other, are cited with the section sign and with the roadmap's full name before every id."

**Why the finding is right.** The house rule for `*Needs:*` lines and Dependencies paragraphs asks for the full roadmap name and a sign before each id. The brief explains what happens otherwise: the content repository's tools read a bare id after a roadmap name as possibly this roadmap's own, and drop it when this roadmap has a section with that number.
- Most of the ids cited here collide with ids of this roadmap: 1.1, 2.4–2.7, 2.11, 3.12–3.14, 4.15–4.18, 5.20–5.22, 5.24, 5.25 and 5.28.
- So the unchanged README's section check gave "0 finding(s)" without checking a single one of these edges.
- With the signs, the check reads them all and lists 132 it cannot resolve. That matches the reviewer's probe, and my own probe of the previous round reported 87 for the three Interpolation families alone.

The mathematics needs these edges. For example, 0.27(b) is dim(Y ⊔ T) − dim T (the quotient formula of HyperfiniteLengthCategoriesPartIII §3.9(c)) rewritten with modularity (§2.7(d) there).

**The pattern, repaired everywhere.**
- Citations of the six families in prose (routes, Checks, Conventions, the scope, the consumers) are signed too, so the README follows one convention.
- The pronoun forms that point back at those roadmaps are signed: "its §6.21", "its §3.14" (twice, at 0.27 and in the scope), "its §1.1(a)" (2.5(c)), "its §§5.24(c) and 5.25(c)" and "its §5.26(c)" (consumers), "its §5.26(b)" (scope).
- The three lists are "InterpolationAtRetainedPlacesPartIII §§4.17(a) and 5.20(a)" (1.1(b)), "HyperfiniteLengthCategoriesPartIII §§3.9(c), 3.11(b)" and "§§3.12(c), 3.13(a)" (Layer 5 routes).
- The one other bare roadmap citation in the README, SimultaneousNearMinimizers 4.21 in the scope, is now §4.21. I checked that section at its open head: it is "Readiness of the selection oracle", as cited.
- In plan.json: five "(InterpolationAtRetainedPlacesPartIII §5.21)" hypotheses, and the 0.27 statement and gap detail ("its §3.14", "its §2.7(d)", "its §3.13(a)", "beside HyperfiniteLengthCategoriesPartIII §3.14"). The plan's prerequisites were already signed.

**The ids themselves were checked, not only their form.**
- HyperfiniteLengthCategories, Parts I–III, in their board designs (`packages/<Name>/design/README.md`): every cited id has a heading there with the content used. Part I: 2.5 (transfer), 4.11 (legality). Part II: 1.1, 1.2, 2.6, 2.7, 4.12, 5.14. Part III: 2.4, 2.7, 2.22, 3.9–3.14, 4.15–4.17.
- InterpolationAtRetainedPlacesPartII, at its latest board revision (`3a28fc4`, round 3): 1.1, 1.9, 2.11, 3.17, 5.28, 5.29, 5.32, 5.33 and 5.34 are all present.
- InterpolationAtRetainedPlacesPartIII, at its latest board revision (`2d89fa8`, round 2): 1.1, 3.11, 4.15–4.19, 5.20–5.22, 5.24 and 5.25 are all present. Its 3.11(a) defines the scope law, and its 4.19(a) makes the high scenery Curtained, as cited. Its own text cites Part II with the section sign.
- InterpolationAtRetainedPlaces: no revision of its design can be read in this checkout. The ids cited (1.4, 2.6 and 4.15, and in prose 1.1, 1.2, 2.8, 5.17 and 6.21) are those the previous round checked at `f39c9e7`, and no id changed this round.

**What the section check now shows, and why it cannot be cleared here.** Each of the 132 lines reads "no roadmap has that name". They fall into two groups:
- *HyperfiniteLengthCategoriesPartII (9 lines) and HyperfiniteLengthCategoriesPartIII (36 lines).*
  - Both are in the merge order (lines 526 and 529 of `merge-order/ORDER.txt`), above the place the dependency check gives this roadmap (after RestrictionSpacesOfStationsPartV, line 627). So they are legitimate suppliers.
  - The gate reads only main and open pull-request heads, and these exist so far only as board packages.
  - These lines clear when their pull requests open, with no edit here.
  - The check lists nothing for HyperfiniteLengthCategories §§2.5 and 4.11, which are on Needs lines too. I did not find out why, and both sections exist in its board design.
- *InterpolationAtRetainedPlaces (4), Part II (37) and Part III (46).* None of the three is in the merge order, on main or in an open pull request. Admitting them is the question of the earlier round's F01, which that repair marked not actionable in this package. This review respects that disposition and puts the question to the human reviewers. These lines clear when the three are admitted.

The finding asks for exactly this exposure ("their admission or availability must be reported separately, not hidden by citation syntax"). No edit of this package can make these roadmaps readable to the gate without hiding the edges again.

## Small corrections

- **C01, applied.**
  - The Conventions provenance sentence now reads: "Every statement of 1.1–5.26 other than 2.5(c) has a declaration … Section 0.27, clause 2.5(c), section 5.28 and the Checks are written here."
  - Same pattern, two other places that make the same claim for 2.5:
    - 2.5's Locators line gains "Clause (c) is written here: as a declaration, the library has only the weaker 2·master ≤ widthTape (masterFits)."
    - plan.json's 2.5 locator gains "masterFits (the weaker 2·master ≤ widthTape)" and "clause (c) written here".
  - Checked at the pinned library: Sec/ThroughSlot.lean at commit 25d68c0 has `masterFits : 2 * z.master ≤ z.widthTape`, under `variable [z.toPlayhouse.OffBook]` and before `variable [PrismAPI]`. No declaration in that file states a bound with 6·master.
  - The other written-here sections already say so on their locator lines: 0.27 ("Locators: written here") and 5.28 ("the composition written here").

## Checks

Dependency check (gate `--candidate`, final README):

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 807 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The edge count is the same as before the signing, because the dependency check cannot see a supplier that exists only on the board.

Section check (gate `--sections`, final README). It exits 1 with 132 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The summary lines and three representative lines:

```
UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/README.md:81: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/README.md:933: InterpolationAtRetainedPlacesPartIII §5.25: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/README.md:257: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); GlobalAndLocalRegisters (#9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
sections: 132 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| Roadmap named in the UNRESOLVED lines | Lines | Distinct sections | Readable text |
| --- | --- | --- | --- |
| HyperfiniteLengthCategoriesPartII | 9 | §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14 | board design; in the merge order |
| HyperfiniteLengthCategoriesPartIII | 36 | §§2.4, 2.7, 3.9–3.14, 4.15–4.17 | board design; in the merge order |
| InterpolationAtRetainedPlaces | 4 | §§1.4, 2.6, 4.15 | not in this checkout; not in the merge order |
| InterpolationAtRetainedPlacesPartII | 37 | §§1.1, 1.9, 2.11, 3.17, 5.28, 5.29, 5.32–5.34 | board revision `3a28fc4`; not in the merge order |
| InterpolationAtRetainedPlacesPartIII | 46 | §§1.1, 3.11, 4.15–4.19, 5.20–5.22, 5.24, 5.25 | board revision `2d89fa8`; not in the merge order |

The section check of the unchanged README gave "0 finding(s) against bd054d837317", and a probe on a scratch copy before the C01 edits gave the same 132 lines as the final README. GlobalAndLocalRegisters is now read at `e7d3cee` (the review saw `7c69287`). Its cited §§3.9 and 5.13 still resolve there: the check lists no line for them.

No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: 1.1–5.26 other than 2.5(c) have library declarations | 2.5(c) against masterFits at the smallest bar = v(R) = 2 (master = 4) | 2.5(c): 6·4 + 2 = 26 ≤ widthTape. masterFits: 2·4 = 8 ≤ widthTape. 26 > 8, so masterFits does not give 2.5(c). The library closes 2·master + 1 ≤ widthTape (2.6(g), in axis_pair) and w + 2 ≤ widthTape·n (4.16(b), in loud_fits) only inside proofs | the sentence is now true; the old one overstated | C01 |
| 2.5 locator line | Sec/ThroughSlot.lean at 25d68c0 | masterFits: `2 * z.master ≤ z.widthTape`, binders OffBook only; no 6·master bound in the file | matches the new sentence | C01 |
| Signed citations, one section each | the ids of the five readable suppliers (table above) | 41 distinct ids looked up: 2 + 6 + 12 headings in the Hyperfinite designs, 9 in Part II at `3a28fc4` and 12 in Part III at `2d89fa8`, with the clauses 3.11(a), 4.19(a), 5.24(c) and 5.25(c) read there; all present | resolve to the cited content | F01 |
| Signed lists | 1.1(b): Part III 4.17(a) (record and replay) with 5.20(a) (panels, record∘replay = id); Layer 5: HyperfiniteLengthCategoriesPartIII 3.9(c) with 3.11(b), and 3.12(c) with 3.13(a) | two sections each, so `§§` | sign agrees with the count | F01 |
| Pronoun forms | "its 6.21" (InterpolationAtRetainedPlaces paints), "its 3.14" (HyperfiniteLengthCategoriesPartIII quotients), "its 1.1(a)" (HyperfiniteLengthCategoriesPartII ≺), "its 5.24(c), 5.25(c), 5.26(b), 5.26(c)" (Part III contracts) | each antecedent is a roadmap named earlier in its sentence; none is this roadmap's own section with that number | a reader no longer has to guess which roadmap | F01 |
| Section graph after signing | the section check on the final README | CYCLE 0, HELD 0, UNRESOLVED 132 (all "no roadmap has that name") | no internal cycle created; the unresolved lines are the exposed supplier edges | F01 |
| SimultaneousNearMinimizers §4.21 | its open head | heading "4.21 Readiness of the selection oracle"; its consumer note names this family's §21 | resolves | sign added |

No mathematical statement, hypothesis, constant or status changed this round, so no Check or worked example needed recomputing.

## For the maintainer

- **The section check now reports 132 UNRESOLVED lines, on purpose.** They clear in two ways and in no other:
  - when HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII open their roadmap pull requests (both are already in the merge order);
  - when InterpolationAtRetainedPlaces and its Parts II and III are admitted. That is the human decision recorded in the earlier round's F01 and in this review's section for the human reviewers.
- **Names other roadmaps cite.** No section id of this roadmap changed. InterpolationAtRetainedPlacesPartV's citations (1.3(c), 2.6(d), 4.15, 4.15(c), 4.16(c), (d), (g), 4.17(a), (d), 5.19, 5.26, 5.26(1)) are unaffected.
- **Ownership against open pull requests.** Nothing new is stated, so there was nothing new to own. The open heads and board designs read this round are those named above.
- **The planned addition** `second-isomorphism-theorem-length-category` stays as it was: planned in this roadmap as 0.27, with its gap entry and its supplier-contract line. Only its citation form changed.

## Beyond the filed text

Nothing new this round. The provenance clause for 2.5(c) records where the clause added in round 2 comes from. The signs change only the form of citations.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §§1–4, 6–26 | 1.1–1.3, 2.4, 2.6–2.11, 3.12–3.14, 4.15–4.18, 5.19–5.26 | same; their citations of InterpolationAtRetainedPlaces, its Parts II and III and HyperfiniteLengthCategories and its Parts II and III now carry the section sign (form only, F01) |
| §5 (the radix floor) | 2.5 | same; signed citations (F01); its locator line now says that clause (c), added beside the filed statement, is written here (C01) |
| The Statuses paragraph (unnumbered) | Conventions, *Sources and statuses* | same: every filed statement keeps its declaration and its status. The provenance sentence now excepts 2.5(c), which is not a filed statement but the clause added beside §5 (C01) |
