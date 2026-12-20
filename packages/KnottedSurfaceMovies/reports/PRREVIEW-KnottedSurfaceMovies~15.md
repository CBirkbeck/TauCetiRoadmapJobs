# Review of KnottedSurfaceMovies (pull request #7229 at 487996a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `347687e`: accepted, with no finding, no small correction and no format note. The one finding of the previous review is repaired: KhovanovHomology at this head keeps its Layers 1 and 8 and §§7.1–7.4 as cross-reference units owned by LinkDiagrams, and its §7.5 is stated on LinkDiagrams §§2.4–2.6 and 3.1–3.4, so the sections this folder cites have one owner each. The two *Needs:* lines and the supplier contract the previous review asked about now name what their text uses. One point is left for the human reviewers: the order against #7143.

## Previous findings

- R01 — repaired: KhovanovHomology §7.4 now reads "Owned by LinkDiagrams §3.4." with `*Needs:* LinkDiagrams §3.4.`; §7.5 reads `*Needs:* LinkDiagrams §§2.4–2.6, 3.1–3.4.` and is stated for "the decorated category of LinkDiagrams §3.1".
- C01 — repaired: §3.1 reads `*Needs:* §1.1; LinkDiagrams §§1.6, 2.1–2.2, 2.6; …`; §4.2 reads `KhovanovHomology §§7.5–7.6; LinkDiagrams §§2.4–2.5`.
- C02 — repaired: the description is unchanged and the head now does what it says (cross-reference units, a LinkDiagrams supplier contract in KhovanovHomology, no DifferentialGeometry or ConformalMapping contract there).
- N01 — repaired: the LinkDiagrams contract reads "Used in Conventions 4–5 and Layers 3 and 4."

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| §3.1 *Needs:* line | text against line; cycle through LinkDiagrams §2.6 | text cites LinkDiagrams §§1.6, 2.1, 2.6 (and §1.5 in a Check) / line lists §§1.6, 2.1–2.2, 2.6; LD §2.6 needs LD §§2.1–2.5, GeometricTopology §4.2, nothing of this roadmap | agrees, no cycle |
| §4.2 *Needs:* line | text against line; cycle through KhovanovHomology §7.6 | text cites KH §§7.5, 7.6, LD §§2.4, 2.5 / line lists the same; KH §7.6 needs KH §7.5, LD §3.4, AlgebraicTopology §§4.3, 7.1, GeometricTopology Layer 1 | agrees, no cycle |
| §4.2, Euler count `χ(Σ) − |E|/2` | product over one arc; one saddle joining two arcs; birth then death, `E = ∅` | count `0`, `−1`, `2` / `χ − |E|/2`: `1 − 1 = 0`, `1 − 2 = −1`, `2 − 0 = 2`; KH §7.6 Check: `2, −1, 0` for sphere, pants, torus | agrees |
| §4.1, carriers of events and schemata | owner of each | events: LinkDiagrams §3.4; schemata: KH §7.5 / KH §7.5 needs LD §§2.4–2.6, 3.1–3.4; KH §7.4 is a cross-reference to LD §3.4 | one owner (R01 repaired) |
| LinkDiagrams contract, "Used in Conventions 4–5 and Layers 3 and 4" | places that cite LinkDiagrams | Conventions 4 (orientation), 5 (larger depth over); §§3.1, 3.2, 4.1–4.3, 4.5 / LD Conventions table: larger `z` over; LD §2.1 exists | agrees |
| Direction of supply | dependency check, section check | no UPWARD or CYCLE / `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; `sections: 0 finding(s) against 992c940595bd` | agrees |

The rows for the untouched statements stand as in the previous review, of `347687e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | LinkDiagrams §1.6 | yes | yes: disc/band models, tangle diagrams with ports | |
| 3.1 | LinkDiagrams §§2.1–2.2 | yes | yes: plane realizations, crossing convention, regions and orientation | |
| 3.1 | LinkDiagrams §2.6 | yes | yes: local normal forms of the three moves, all orientations and over-strand choices | added on the line at this head |
| 3.1 | GeometricTopology §§1.1, 1.7 | yes | yes | unchanged items |
| 4.2 | KhovanovHomology §7.5 | yes | yes: codimension analysis, finite determinacy, normal forms, fifteen schemata | now stated on LinkDiagrams' carriers |
| 4.2 | KhovanovHomology §7.6 | yes | yes: `#births − #saddles + #deaths`, descent to `χ(Σ)` | added on the line at this head |
| 4.2 | LinkDiagrams §§2.4–2.5 | yes | yes: general-position floor for link or surface families; relative ambient extension | |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes | unchanged items |

- Source locators checked against the text this round: 0; the changed lines carry none (the seeded sample does not fall in them beyond the two *Needs:* lines).
- Cross-roadmap citations resolved at this head: LinkDiagrams §§1.5, 1.6, 2.1, 2.2, 2.4, 2.5, 2.6, 3.1, 3.3, 3.4 and Conventions; KhovanovHomology §§7.4, 7.5, 7.6 and its LinkDiagrams contract.
- KhovanovHomology at this head names LinkDiagrams 116 times; LinkDiagrams and KhovanovHomology name this roadmap only in scope and consumer lists, in no *Needs:* line.
- Record: four layers, ids and subjects as at the merge base; no heading or item removed.
- Automatic checks: all passed. `Suggested.lean` is unchanged since `347687e` and elaborates with no error and no warning; it has no sorried theorem to probe. Signatures: `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ`.
- Changes outside the listed folders: none.

Overlap check: read KhovanovHomology (this head), LinkDiagrams (this pull request), SurfacesInFourManifolds; plane diagrams, their movies, the general-position floor and the ambient extension are LinkDiagrams'; the movie theorem in `ℝ³ × [0, 1]` and the movie Euler count are KhovanovHomology's (§§7.5–7.6); diagrams on surfaces and the relative movie theorem are owned here. #7143 changes this README in the other direction; the description states the order.

Source independence: changed passages only. 3 changed passages read (two *Needs:* lines, one contract sentence); they cite roadmaps and no source, so nothing was compared with a source; largest share Roseman98, 4 of 20 locators, as in the previous review. The arrangement was not compared: no layer added, removed or reordered.

Research link: Layer 4 is the relative form of the Carter–Saito (1993) movie-move theorem and Roseman's moves (1998), which Jacobsson (2004) and Bar-Natan (2005) use for Khovanov functoriality, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, and Queffelec–Wedrich (2021) in thickened surfaces. Rests on the README's references and on those texts as read in an earlier review.

Scope: mainstream mathematics — the change adds no target or source; headlines rest on Carter–Saito (J. Knot Theory Ramifications 2, 1993) and Roseman (Banach Center Publ. 42, 1998), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005), both verified from running heads; no source author matches `kim-em`.

## Not verifiable

- Carter–Saito 1993 and 1998, Roseman 1998 and Smale 1959 were not read; their locators lie in text the change does not touch.
- No trial merge against #7143 was run; the conflict is taken from the overlap computation and the description's own paragraph.

## Source issues

- none

## For the human reviewers

- #7143 (same author) rewrites the same *Needs:* lines of this README in the opposite direction (KhovanovHomology §7.5 taken from this roadmap's §§4.1–4.2, 4.5). The description fixes no order: whichever merges second is rebased, and one direction of supply must be chosen.
