# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head; this round read the title and the description against the head, and both small corrections of the previous review are repaired in the description. One small correction remains, a sentence of the description that presents a section of DerivedDeRhamCohomology as still to be added when it is on main as §0.27, and one format note, none blocking; one licence question is left for the human reviewers.

## C01 — The description presents *p-bases of local rings and regularity over a perfect field* as a pending addition; it is DerivedDeRhamCohomology §0.27 on main

A reader of the dependency paragraph counts a fourth pull request to wait for. The sentence, in the paragraph that opens "Three suppliers are open pull requests that must merge first", ends: "which in turn rests on the section *p-bases of local rings and regularity over a perfect field* that ResolutionInPositiveCharacteristicPartV (#7897) adds to the same layer." ResolutionInPositiveCharacteristicPartV is on main, and so is the section: `### 0.27 p-bases of local rings and regularity over a perfect field` in `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` (line 409 at this head, which has merged main). Would write: "which in turn rests on DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*), on main." The README's scope paragraph names the same section by its title and by the roadmap that placed it (line 1876); it could give the id §0.27 as well.

## N01 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line follows the route with no blank line, so it renders inside the route's paragraph.

## Deferred findings

- D02 — stands (the colliding ids are AdicSpacesPartII §R0.23 and SchemeAndStackFoundations §0.36; the description now names both and says the second to merge renumbers).

## Previous findings

- C01 (the description's "§0.32") — repaired: "SchemeAndStackFoundations also gains the three signatures of its new §0.36 in `Suggested.lean`".
- C02 (the second colliding id unnamed) — repaired: "Another open pull request also adds an AdicSpacesPartII §R0.23 and a SchemeAndStackFoundations §0.36".
- N01 (the *Needs:* line of ProfiniteCohomologyPartII §1.7) — not repaired: N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| ProfiniteCohomologyPartII §1.7, which the description names as consumed by 1.1: for `g, h ∈ G_d(S)`, `j − i ≤ d`, `(gh)_ij − g_ij − h_ij ∈ S` | `S = 2ℤ ⊆ ℤ`, `d = 2`, `g = h = e₀₁(2)e₁₂(2)`; `S = ½ℤ ⊆ ℚ` (not multiplicatively closed), `g = h = e₀₁(½)e₁₂(½)` | first: `g₀₂ = 4`, `(gh)₀₂ = 4 + 2·2 + 4 = 12`, difference `12 − 8 = 4 ∈ 2ℤ`. Second: difference `g₀₁h₁₂ = ¼ ∉ ½ℤ` | holds for the ideal; fails without `S·S ⊆ S`, as the section's Check says | none |

The rows for the statements the change does not touch stand as in the previous review, of `9d8259e`.

- Folder: 0 changed lines since the previous review; no section, target, source or statement added, and no file changed outside the folder since.
- Description read sentence by sentence against this head. Confirmed: the pull request adds the roadmap (README, `Suggested.lean`, `metadata.toml`; 2359 lines); one new section at the end of a layer in each of five supplier folders (AdicSpacesPartII §R0.23, DefectOfValuedFields §4.2, ProfiniteCohomologyPartII §1.7, SchemeAndStackFoundations §0.36, TropicalAndBerkovichArithmetic §0.33), each the next id after main's last (R0.22, 4.1, 1.6, 0.35, 0.32); one consumer entry in ProfiniteCohomologyPartII naming 1.1; three signatures and three Mathlib imports in `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`; in TropicalAndBerkovichArithmetic one sentence appended to the AdicSpacesPartII entry and two new entries; no file of DerivedDeRhamCohomology in the diff.
- Clauses of *p-bases of rings*: (d) is cited in 4.2 (line 592), 4.3 (line 632) and 9.2 (line 1548); (f) in 5.4 (line 819), as the description says.
- Suppliers: of the 13 roadmaps under `## Exact supplier contracts`, 11 are on main; ResolutionInPositiveCharacteristicPartIV and MetricUltraproductsOfNormedRings are open, and the section of ResolutionInPositiveCharacteristicPartII is the third open supplier, as the description says. Every layer but Layer 2 has a *Needs:* line citing ResolutionInPositiveCharacteristicPartIV; Layer 2 has none. MetricUltraproductsOfNormedRings is cited in 4.1 only.
- Summary block against the README's Summary: the end goals (the two theorems of DivisorClassesOnSurfacesOverFiniteFields), the chain through Parts VII, III and II, and the five statements 4.3, 5.4, 8.4, 10.3, 10.4 agree; `exists_algebraic_frame` and `not_strictAnti_of_frame_gap` are declared.
- Lean: `Suggested.lean` elaborates with `sorry` the only warning (four theorems, lines 179, 203, 230, 251).
- Automatic checks, run again: every check passed, the supplier-gap check included. Dependency check: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ResolutionInPositiveCharacteristicPartIV (#9179 at 28f9b8d) and MetricUltraproductsOfNormedRings (#7675 at bab5dad) read at their open heads. `metadata.toml`: `math.AG`, `core = true`. No unit of the folder changes fingerprint.
- Filed text: no passage changed, none compared; departures: none.
- Overlap check: read SchemeAndStackFoundations and AdicSpacesPartII (the two ids another open pull request also adds: D02) and ResolutionInPositiveCharacteristicPartIV as in the previous review; nothing shared beyond what that review records.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- The description's sentence on the number of review rounds behind the port: a statement about process that the files do not record.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and in Tau Ceti's carriers the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`). The README records that repository as Apache-2.0.
