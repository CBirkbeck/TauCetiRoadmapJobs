# Review of RestrictionSpacesOfStationsPartV (pull request #9182 at 6bc38e1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the last review, so this round read the title and the description against the head. The description now names the three suppliers that the earlier correction asked for, but one of its clauses has gone out of date: RestrictionSpacesOfStationsPartII has an open pull request, and the six sections cited from it exist at that head with the content used here. There are one small correction and three format notes (carried, the README being unchanged), none blocking; one fact about suppliers that no check tracks is left to the human reviewers.

## C01 — The description says RestrictionSpacesOfStationsPartII has no pull request; it has one.

The description says "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are suppliers too […] they have no pull request yet, so the merge order does not list them". That holds for the first two. RestrictionSpacesOfStationsPartII is now the open pull request #9230, so a reader is told that nothing can be merged first when there is a pull request that must be; the merge-order paragraph and the task list under the description do not name it either.

Text that would be right: "HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are suppliers too, cited by id on the *Needs:* lines and in the layers' Dependencies; they have no pull request yet and must reach main before this roadmap. RestrictionSpacesOfStationsPartII is a supplier with an open pull request, which merges first." The generated task list and merge-order paragraph would then be written again to include it.

## N01 — The *Needs:* ids of RestrictionSpacesOfStationsPartII and the two HyperfiniteLengthCategories roadmaps carry no section sign.

`RestrictionSpacesOfStationsPartII 1.2` and the like (the Conventions announce the form) name the roadmap before every id, one id per item, and no false edge is read from them. RestrictionSpacesOfStationsPartII now has a pull request: its 62 unsigned ids (1.1, 1.2, 1.6, 2.7, 3.10, 4.18, each also a section number of this roadmap) would be written `RestrictionSpacesOfStationsPartII §1.2`, and the Conventions sentence that explains the unsigned form would drop that roadmap.

## N02 — The letter d has four uses, and the Conventions' list of overloaded letters omits it.

d is the scale of RestrictionSpacesOfStationsPartII §1.1 (F5, 3.13), a pulse (1.5, 2.7, 3.12–3.15, 4.19), the second index of a crate C(k, d) (1.1, 3.15(a)) and a moderate real in 1.4(c) and 3.12(b). Adding d to the list of overloaded letters, or renaming the real of 1.4(c) and 3.12(b), would help.

## N03 — "Hyperfinite" is never tied to the supplier's word for it.

The README speaks of hyperfinite types throughout (lanes, the menu, the type I of 1.6); HyperfiniteLengthCategories §3.6 calls these types internally finite. One clause in the Conventions ("hyperfinite: internally finite in the sense of HyperfiniteLengthCategories §3.6") would let a reader find the definition.

## Previous findings

- The previous report, of 6bc38e1, had no finding (no R-numbered remark). Its small correction C01 (the description called three suppliers consumers) is repaired in the description, which now says "are suppliers too, cited by id on the *Needs:* lines"; the repair's clause "no pull request yet" is C01 above. Its format notes N01–N03 are not repaired (README unchanged) and are kept.

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.22(f) `weightedDebt_add` (named in the description's summary) | ℤ, one component, w = 1; X = 6ℤ, Y = 4ℤ, Z = 10ℤ | debt(X,Y) = log 3 − log 2 = 0.405465; debt(Y,Z) = log 2 − log 5 = −0.916291; sum −0.510826 | debt(X,Z) = log[10ℤ:30ℤ] − log[6ℤ:30ℤ] = log 3 − log 5 = −0.510826; Lean body: `relIndex X Y` = [Y : X ∩ Y] | true | none |
| 0.22(a) `weightedLength_add` (named in the description's summary) | 4ℤ ≤ 2ℤ ≤ ℤ, w = 1 | 0.693147 + 0.693147 = 1.386294 | log[ℤ:4ℤ] = log 4 = 1.386294 | true | none |

The rows of the other statements stand as in the previous review, of 6bc38e1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.8, 2.9, 3.11–3.16, 4.19, 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | open head 8a7fff1 of #9230: "1.2 Matrices at a station" has fare, load, step, OkLocal, vertical, atPrime, clause (d) |
| 2.9, 3.10, 3.12–3.14, 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | open head: "1.1 Widths and live slots": the scale d (basic or bigger), slotCap, live slots, widths, clauses (b), (c) |
| 3.10–3.14, 3.16, 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | open head: "1.6 Lattice modes and notches": canon, sep, ratio, twist, flag, valid, clause (c) |
| 3.16, 4.17, 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | open head: "2.7 Printings and plates": permits and pairings |
| 3.11, 3.13, 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | open head: "3.10 The flight page": coherent families, sepBill, ratioBill |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes | open head: "4.18 Tensor units, universal orders and the gauge law": HasOrder, spin |

- Change since the previous review: 0 lines in the folder, nothing outside it; no section, target or source added, so the full review of 6bc38e1 stands for the files.
- The description read sentence by sentence against the head: the three end results and the roadmaps named for them, "fifth of six", the floor volume 2·bar·multiple(I)·bar², the two Lean names, the consumers RestrictionSpacesOfStationsPartVI and InterpolationAtRetainedPlaces (README, Downstream consumers), 1007 added lines in three files, no path outside the folder: all agree with the head, except the clause of C01. The title says the pull request adds the roadmap, which it does.
- Cross-roadmap citations: the six ids cited from RestrictionSpacesOfStationsPartII resolved again, now at the head of its pull request (table above); its Downstream consumers lists this roadmap with the same six sections. HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are still board designs only (neither on main nor in an open pull request).
- Automatic checks: all passed. Dependency check rerun: "depcheck: 153 roadmaps, 794 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)"; it reads five open heads and does not read RestrictionSpacesOfStationsPartII. No fingerprint changes. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives three warnings, each "declaration uses `sorry`"; no `set_option`; two Mathlib module imports.
- Filed text: no passage changed, so none compared this round; departures: none (21 sections compared at this head by the previous review).

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStations (the lists of roadmaps on main and by results are empty). Shared objects: lattice modes, matrices at a station, pairings and tensor units, owner RestrictionSpacesOfStationsPartII, cited here and, at its head, handed to this roadmap only as a consumer ("lands, volumes and berths" are left to this roadmap in its Scope); lengths and gaps of one module, owner RestrictionSpacesOfStationsPartIV §1.1; nothing owned twice.

Source independence: changed passages only; the folder has none, so no passage was compared this round. As in the previous review: 22 passages compared with 3 sources, none shared; largest share OAI26lib, 22 of 29 locator groups; contents compared with OAI26lib's folders: independent.

Research link: Layers 1–4 are the lattice form of the local length, power lattices, depths and node of OpenAI (2026), OAI26TSF Defs. 16.5–16.9 and Thm. 16.10 and OAI26BSD Defs. 3.33, 3.81 and Thm. 3.34, used toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and Provenance and on both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: every section restates declarations of openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Ambient/Basin), read there; 0.22 and 0.23 are the common forms of its vol, debt and clip lemmas. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- The task list and the merge-order paragraph of the description are generated and were not checked beyond the absence of RestrictionSpacesOfStationsPartII's pull request from them.
- The description's count of review rounds and the models named for them were not checked.
- HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII exist as designs on the board only; their ids can still change when their packages are written.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are board designs with no pull request, and RestrictionSpacesOfStationsPartII is the open pull request #9230. The section check reads none of their unsigned *Needs:* items, and the description's merge order names none of them, so nothing holds this pull request behind them.
