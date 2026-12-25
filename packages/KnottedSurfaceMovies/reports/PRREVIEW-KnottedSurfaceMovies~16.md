# Review of KnottedSurfaceMovies (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in the folder since `487996a`, with the pull request's title and description read against this head: accepted, with no finding, no small correction and no format note. Every sentence of the description that concerns this folder agrees with the head: the roadmap takes plane diagrams, movies, the general-position floor and the ambient extension from LinkDiagrams, and from KhovanovHomology only §§7.5–7.6. One point is left for the human reviewers: the order against #7143, which the description's prose now states.

## Previous findings

- none: the previous report, of `487996a`, has no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed (text side / computed side) | Result |
|---|---|---|---|
| Description: "from KhovanovHomology only §§7.5–7.6" | every KhovanovHomology section id in the README | ids cited: §7.5 (8 places), §7.6 (1), §§7.5–7.6 (2) / none of §§1.x, 7.1–7.4, 8.x remains | agrees |
| Description: plane diagrams, movies, floor, extension "from LinkDiagrams" | every LinkDiagrams id in the README against LinkDiagrams' headings at this head | cited §§1.5, 1.6, 2.1, 2.2, 2.4, 2.5, 2.6, 3.1, 3.3, 3.4 / all ten are headings there; its consumer entry lists the same ten | agrees |
| Description: DifferentialGeometry lists this roadmap "as a consumer of orientations" | §1.2 *Needs:* and the contract against the consumer list changed since `487996a` | README: "DifferentialGeometry Layer 2 (orientations)", used in §1.2 / list: "Orientations (2): KnottedSurfaceMovies" | agrees |
| Description: the record classifies the changed sections as editorial | the 30 units of this folder in the fingerprint report | 30 editorial as recorded and as read, 0 otherwise / the folder's diff against the base only retargets citations and names §2.6 and §7.6 on two *Needs:* lines whose text already used them | agrees |
| `morseEulerCount` against `χ(Σ) − |E|/2` (§2.3, cited by §4.2) | `[]`; `[saddle]` joining two arcs; `[birth, death]` | `0`, `−1`, `2` / `χ − |E|/2`: product over one arc `1 − 1 = 0`; `1 − 2 = −1`; sphere `2 − 0 = 2` | agrees |
| Direction of supply | dependency check, section check | no UPWARD or CYCLE / `depcheck: 139 roadmaps, 689 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd` | agrees |

The rows for the untouched statements stand as in the previous review, of `487996a`. The diff since then changes no section of this folder, so no table of supplier citations is owed; the citations above were resolved again at this head.

- Source locators checked against the text this round: 0; no line of the folder changed.
- Cross-roadmap citations resolved at this head: LinkDiagrams §§1.5, 1.6, 2.1, 2.2, 2.4–2.6, 3.1, 3.3, 3.4; KhovanovHomology §§7.5, 7.6; DifferentialGeometry Layer 2.
- Record: four layers, ids and subjects as at the merge base; one heading added (the LinkDiagrams supplier contract), none removed; no Lean declaration added, removed or restated.
- Fingerprints: 30 units of this folder, all recorded and read as editorial; none requires more than at the base.
- Title and description: read whole against the folder's change from the merge base (71 lines) and against the head; no sentence about this folder is contradicted, and the added supplier is stated.
- Automatic checks: all passed. `Suggested.lean` elaborates with no error and no warning; it has no sorried theorem to probe. Signatures: `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ`.
- Changes outside the listed folders and the record file: none.
- Filed text: none found.

Overlap check: read KhovanovHomology (this head), LinkDiagrams (this pull request), SurfacesInFourManifolds; plane diagrams, their movies, the general-position floor and the ambient extension are LinkDiagrams'; the movie theorem in `ℝ³ × [0, 1]` and the movie Euler count are KhovanovHomology's (§§7.5–7.6); diagrams on surfaces and the relative movie theorem are owned here. #7143 changes this README in the other direction; the description states the order.

Source independence: changed passages only. 0 passages changed in the folder, so nothing was compared with a source; largest share Roseman98, 4 of 20 locators, as in the previous review. The arrangement was not compared: no layer added, removed or reordered.

Research link: Layer 4 is the relative form of the Carter–Saito (1993) movie-move theorem and Roseman's moves (1998), which Jacobsson (2004) and Bar-Natan (2005) use for Khovanov functoriality, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, and Queffelec–Wedrich (2021) in thickened surfaces. Rests on the README's references and on those texts as read in an earlier review.

Scope: mainstream mathematics — the change adds no target or source; headlines rest on Carter–Saito (J. Knot Theory Ramifications 2, 1993) and Roseman (Banach Center Publ. 42, 1998), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005), both verified from running heads; no source author matches `kim-em`.

## Filed text

Filed text: none found.

## Not verifiable

- Carter–Saito 1993 and 1998, Roseman 1998 and Smale 1959 were not read; their locators lie in text unchanged since the previous review.
- No trial merge against #7143 was run; the conflict is taken from the overlap computation and the description's own paragraph.

## Source issues

- none

## For the human reviewers

- The description's prose says this pull request merges before #7143 (same author, opposite direction of supply for KhovanovHomology §7.5), while its generated merge-order block fixes no order between the two. The prose is the author's decision; confirm it before merging either.
