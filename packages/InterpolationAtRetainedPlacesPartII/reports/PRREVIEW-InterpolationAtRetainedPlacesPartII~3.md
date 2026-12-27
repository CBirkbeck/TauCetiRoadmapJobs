# Review of InterpolationAtRetainedPlacesPartII (pull request #9347 at a2333eb)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the six lines changed since 28ed0ab raises no finding. Both small corrections of the previous review are repaired: the three consumer bullets now agree, section by section, with what InterpolationAtRetainedPlacesPartIII, PartIV and PartV cite at their open heads, and the description's prose on suppliers without a pull request is true at this head. The title and the description's prose contradict nothing at this head and leave no change unstated. There are no small corrections and two format notes, neither blocking; the deferred finding on SimultaneousArithmeticRealization still stands on the board, and one licence question is left for the human reviewers.

## Deferred findings

- D01 — stands

## N01 — The needs lines cite five suppliers without ids

Unchanged from the previous review. Each needs line points to its layer's Dependencies paragraph for the ids of InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories roadmaps. InterpolationAtRetainedPlaces has an open head the section check could read; writing its signed ids on the needs lines (for example `InterpolationAtRetainedPlaces §§2.6 and 2.10` in 4.20) would let the check see those edges.

## N02 — The generated `depends-on` block still says InterpolationAtRetainedPlaces has no pull request

The description's prose says, correctly, that InterpolationAtRetainedPlaces is an open roadmap pull request that merges before this one; the generated `depends-on` block below it lists "InterpolationAtRetainedPlaces (no pull request yet)", and the `merge-order` block does not name that pull request. Regenerating the two blocks would remove the contradiction a reader sees between prose and blocks.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (five suppliers without a pull request) — repaired: "Four suppliers have no roadmap pull request … InterpolationAtRetainedPlaces is an open roadmap pull request whose head has every section this README cites".
- C02 (consumer bullets and 5.36) — repaired: Part III "…5.28–5.30 with 5.30(b), and 5.32–5.34"; Part IV "…5.28, 5.29 and 5.32–5.34"; Part V "uses 1.1(a)–(b), 1.2, 1.3, 1.5(a), 1.9, 2.13, 2.15, 3.17, 3.18, 3.19(c), 5.28 and 5.32–5.34".
- N01 (needs lines without ids for five suppliers) — not repaired: unchanged; kept as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Downstream consumers, bullet for Part III (changed) | every `InterpolationAtRetainedPlacesPartII §` citation at Part III's open head (e6724e6) | cited: 1.1–1.9 (1.4 on the needs line of its 3.12), 2.13–2.15, 3.16, 3.17, 3.19(c), 5.28–5.30, 5.32–5.34; §5.36 cited 0 times; bullet lists the same set | agrees | none |
| Downstream consumers, bullet for Part IV (changed) | every such citation at Part IV's open head (c078345) | cited: 1.1(a), 1.9, 2.11, 3.17, 5.28, 5.29, 5.32, 5.33, 5.34; "5.36" occurs 0 times in its README; bullet lists the same nine | agrees | none |
| Downstream consumers, bullet for Part V (changed) | every such citation at Part V's open head (71a381e) | contract: §§1.1–1.3, 1.5, 1.9, 2.13, 2.15, 3.17–3.19, 5.28, 5.32–5.34; 1.5(a) at its siren, 2.13 and 3.17 on needs lines; "5.36" occurs 0 times | agrees | none |
| 1.4 snapshots (cited by the changed text for Part III) | Part III's use in its 3.12(c): soundstage(z) = s from snapshot(σ) = s | 1.4 states: alike stage data equal; soundstages with equal stage data equal (StageLimits a proposition); 8 components compared; that is the clause Part III uses | holds; covers the use | none |
| Who rests on 5.36 after the change | this README | 5.36 is cited at 5.31 (route and needs line) and in the Dependencies of Layer 5 only; no consumer bullet names it; the three consumers cite it nowhere | consistent | none |
| The description: suppliers without a pull request | the open heads, main, the board's packages and merge order | HyperfiniteLengthCategories, PartII, PartV: 3 accepted designs, all in the merge order before this roadmap; SimultaneousArithmeticRealization: target and two design reviews, no design, not in the merge order; 3 + 1 = 4 | description true | none |
| The description: sections of InterpolationAtRetainedPlaces | its open head (0befce8) | the 12 headings 1.1, 1.3, 2.6, 2.7, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14, 5.19, 6.20 all exist; they are the 12 the supplier contract lists | description true | none |

The rows of the previous review for untouched statements stand as in the previous review, of 28ed0ab.

- The seeded sample: none of the 15 sampled sections lies in the changed passage (the three consumer bullets); they stand as checked at 28ed0ab. No locator is flagged as unverified.
- Filed text: one paragraph compared (the three changed consumer bullets, against the filed supplier statement and list of cited roadmaps, board issue 41809); departures: none. The per-consumer lists of sections are beyond the filed text and are true at the consumers' heads.
- Cross-roadmap citations resolved in the changed lines: 20 (table below); Part II citations read at the three consumers' heads: all of them, by id.
- The description against the head: SimultaneousArithmeticRealization occurs in the Dependencies paragraph of each of the five layers; no needs line gives an id for the four suppliers or for InterpolationAtRetainedPlaces; RestrictionSpacesOfStationsPartVI, SimultaneousArithmeticRealizationPartV, SimultaneousNearMinimizers and GlobalAndLocalRegistersPartV occur under Downstream consumers only; the summary block's six claims (retained places as [K : ℚ] embeddings, the count for every number field, finiteness through Tau Ceti's Northcott statement, blurring without Galois or nonempty lanes, one transfer from fields with a square root of −1, Part IV's page classes) each match 1.2, 1.2(c), 3.19, 4.22(d), 2.13 with 5.35, and the consumer bullet; the reports on the board show two package reviews and two red-team rounds.
- Automatic checks: all passed at this head; I reran the dependency check and the section check (output below).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`sorry`, line 101); the file is unchanged since 28ed0ab, so the signatures and the one-tactic probe stand.
- metadata.toml: topic math.NT, `core = true`, unchanged. No change outside the folder. No fingerprint changes to classify.

Overlap check: read InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV and GlobalAndLocalRegisters (no roadmap on main is close); nothing shared. Parts III to V cite the sections of this roadmap under the ids defined here and own none of its objects.

```text
depcheck: 168 roadmaps, 951 edges, 0 problem(s)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations of the changed lines (the consumer bullets carry no needs line; these are the citations they contain).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes, heading | The section page |
| Downstream consumers | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes, heading | The cold page |
| Downstream consumers | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes, heading | Plus slots and air |
| Downstream consumers | RestrictionSpacesOfStationsPartVI §1.2 | yes (open head) | yes, body read | Fair(z) has SectionPage, ColdPage and PlusPage among its fields |
| Downstream consumers | ObstructionToMixingPartIII §6.21 | yes (open head) | yes, body read at 28ed0ab | The veto; (d) the goal |
| Downstream consumers | SimultaneousArithmeticRealization §3.15 | no | not checkable | deferred (D01) |
| Downstream consumers | SimultaneousArithmeticRealization §4.16 | no | not checkable | deferred (D01) |
| Downstream consumers | SimultaneousArithmeticRealization §4.17 | no | not checkable | deferred (D01) |
| Downstream consumers | SimultaneousArithmeticRealizationPartV §5.24 | yes (open head) | yes, body read | (c): Audience holds under WAPI and PrismAPI |
| Downstream consumers | HyperfiniteLengthCategoriesPartV §1.2 | yes (accepted board design) | subject agrees (heading) | Observers, nearness, the specification, ready |
| Downstream consumers | SimultaneousNearMinimizers §4.21 | yes (open head) | yes, heading | Readiness of the selection oracle |
| Downstream consumers | GlobalAndLocalRegisters §5.15 | yes (open head) | yes, body read | (d) defines a delivery |
| Downstream consumers | GlobalAndLocalRegistersPartV §6.16 | no | not checkable | named for what a later part takes; not a prerequisite of this roadmap; GlobalAndLocalRegisters §5.15 names the same owner |
| Downstream consumers | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes, heading | Witt prisms |
| Downstream consumers | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes, heading | The prism statement holds |
| Downstream consumers | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes, heading | Branch kernels, the tag rule and WAPI |
| Downstream consumers | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes, heading | The world rules |
| Downstream consumers | InterpolationAtRetainedPlacesPartIII (consumer) | yes (open head) | yes | cites exactly the sections the bullet lists |
| Downstream consumers | InterpolationAtRetainedPlacesPartIV (consumer) | yes (open head) | yes | cites exactly the sections the bullet lists |
| Downstream consumers | InterpolationAtRetainedPlacesPartV (consumer) | yes (open head) | yes | cites exactly the sections the bullet lists |

Source independence: changed passages only: 3 passages (the consumer bullets) compared with 3 sources; they are lists of this roadmap's and other roadmaps' section ids and share no wording with a source. Largest share: OAI26lib, 35 of 46 locators, as at 28ed0ab; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the four supplies 4.27 are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*; Layers 1–5 lead to its Theorem 15.1, which the collection's assemblies use for the zeros and rank of elliptic L-functions and for finite Ш. Rests on the README (Summary, 4.27, 5.35), the filed text and OAI26TSF pp. 175 and 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit. Every headline (2.13, 3.19, 4.27, 5.31, 5.36) and central notion is a declaration of OAI26lib, openai/math lean/OAI/NumberTheory/EllipticRank at 25d68c0, which I read. Field: number theory. Sources by OpenAI; no match with the pull request's author.

## Not verifiable

- The citations of SimultaneousArithmeticRealization: the roadmap has no text on main, at an open head or as an accepted design (D01).
- GlobalAndLocalRegistersPartV §6.16(d), named in the bullet for Part V: no text on main or at an open head; it is not a prerequisite of this roadmap.
- The last sentences of the description's generated merge-order block are cut in the copy I read; the block is outside this check.

## Source issues

- none

## For the human reviewers

- `finite_setOf_commonPrice_lt` in `Suggested.lean` has the statement and binder names (K, σ, ι, κ, r; `{A : σ → Matrix ι κ K | commonPrice A < r}.Finite`) of `baskets` in OAI26lib EllipticRank/Ambient/Menu/Baskets.lean (openai/math, Apache-2.0 per the filed text). `commonPrice` is also that library's name.
- The deferred finding D01 stands: SimultaneousArithmeticRealization, cited 34 times, has no accepted design, no place in the merge order and no pull request. Whether this pull request waits for it is the board's decision.
