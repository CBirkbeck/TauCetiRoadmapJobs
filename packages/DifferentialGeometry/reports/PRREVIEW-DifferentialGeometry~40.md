# Review of DifferentialGeometry (pull request #7229 at 84327cd)
**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `16a3d48`, and a check of the pull request's title and description against this head. The changed line, the LinkDiagrams entry of *Downstream consumers*, now lists Layer 3 and 5.1's boundary orientation, as the previous review's first correction asked; it agrees with every citation of DifferentialGeometry in LinkDiagrams at this head, and the title and description say nothing about this folder that the head contradicts. Accepted with one small correction, carried from the previous review and concerning untouched text, and no format note; nothing is left for a human to decide on this folder.

## C01 — Untouched text: *Downstream consumers* (README lines 3168–3233) still omits two consumers that are on main

A reader who changes Layer 2, Layer 3, 5.1 or 5.5b and consults this list for the roadmaps affected does not find KnottedSurfaceMovies or SurfacesInFourManifolds. KnottedSurfaceMovies takes Layer 2 (orientations) for its §1.2 (its README at this head, lines 194 and 728). SurfacesInFourManifolds takes Layer 3 (flows), 5.1 (boundary orientations) and 5.5b (faces) (its README at this head, lines 322, 374, 1097, 1139 and 1150, with its own `### From TauCetiRoadmap.DifferentialGeometry` contract). Neither name occurs anywhere in this README. This pull request did not cause the omission and need not repair it; a clause under "Flows" for SurfacesInFourManifolds (3, 5.1, 5.5b) and one under "Orientations and the degree" for KnottedSurfaceMovies (2) would do.

## Previous findings

- The previous report, of `16a3d48`, had no finding (no R01). Its first small correction (the LinkDiagrams entry omitted Layer 3 and Layer 5) is repaired: the line now reads "**LinkDiagrams** (2, 3 with 3.2, 3.3, 3.5, and 5.1's boundary orientation)". Its second is not repaired and is C01 above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Changed line 3229: LinkDiagrams consumes 2, 3 with 3.2, 3.3, 3.5, and 5.1's boundary orientation | every line of the LinkDiagrams README at this head that names DifferentialGeometry (13) | Layer 2: 687, 726, 789, 820, 987; Layer 3: 518–519; §§3.2, 3.3, 3.5: 538, 558, 687, 752, 762, 821, 987; Layer 5: 726, 820, 988 | every id listed is cited, every id cited is listed | none |
| 5.1 outward-first boundary orientation (cited by the changed line) | closed upper half-plane `y ≥ 0`; unit square | outward `−e_y`, boundary basis `e_x`: `det(−e_y, e_x) = 0·0 − 1·(−1) = +1`, so the bottom edge runs rightward | agrees with the README's own example (bottom edge rightward, counterclockwise boundary) and with `∫_a^b f′ = f(b) − f(a)` in dimension 1 | none |
| Consumer list against KhovanovHomology at this head | its README and `Suggested.lean` | 0 lines name DifferentialGeometry in either file; at the merge base this README named KhovanovHomology on line 3229 only | removal of the old entry right | none |
| Consumer list against KnottedSurfaceMovies and SurfacesInFourManifolds (C01) | their READMEs at this head | 3 and 6 lines name DifferentialGeometry; this README names neither roadmap | omission stands | C01 |

The rows of the previous review for untouched statements (3.2, 3.3, 3.5) stand as in the previous review, of `16a3d48`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Downstream consumers*, line 3229 | LinkDiagrams, as consumer of Layers 2 and 3, §§3.2, 3.3, 3.5 and 5.1 | yes, at this head (its §§2.4–2.5, 3.1–3.3 and its supplier contract) | yes | a consumer entry, not a supplier citation; no supply edge is added |

- Change since `16a3d48`: one line of the README; `Suggested.lean`, the headings, the layers and the Lean declarations are unchanged. Against the merge base the folder differs in that line only: no layer, item or declaration removed, retitled or added.
- Ids of the changed line resolved in this README: Layer 2 (line 1007), Layer 3 (line 1255), Layer 5 (line 1646) with 5.1's boundary orientation `TauCeti.boundaryOrientation` (line 1658).
- Cross-roadmap citations resolved at this head: LinkDiagrams (13 lines), KhovanovHomology (0), KnottedSurfaceMovies (3), SurfacesInFourManifolds (6).
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 193 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`. No file changes outside the pull request's own folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Elaboration: `lake env lean` on `Suggested.lean` gives 36 `declaration uses sorry` warnings and nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- Seeded sample: none of its eight targets lies in the changed line or in text that cites it; not re-read. The downstream-use check belongs to a full review and was not made.
- Pull request text, read against this head: the title (a LinkDiagrams roadmap is added) and, for this folder, "The lists of consumers in DifferentialGeometry and GeometricTopology now name LinkDiagrams where they named KhovanovHomology" (line 3229, this README's only mention of either), "drops its contracts with DifferentialGeometry and ConformalMapping" (KhovanovHomology names DifferentialGeometry nowhere) and "LinkDiagrams consumes only GeometricTopology, DifferentialGeometry and ConformalMapping" (its three `### From TauCetiRoadmap.…` contracts) all hold. The description says that it revises roadmaps on main; in this folder it removes no section, headline or declaration and adds or drops no supplier, so nothing is left unstated. Its merge-order paragraph names #334 as also changing this folder.

Overlap check: read DeRhamCohomologyAndDuality, RiemannianGeometry and ContactGeometry by name only (the change adds no object, so none can be newly shared); read LinkDiagrams' ownership entry for this roadmap (its README, lines 889–891): orientations, boundary orientation and flows stay DifferentialGeometry's, the link, surface and chart sign comparisons are LinkDiagrams'; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the one changed line is a roadmap's name with section numbers and carries no source wording; largest share [Lee], 59 of 61 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: layers 8–10 reach the de Rham theorem, Poincaré duality and degree theory (Lee 2013; Bott–Tu 1982, Ch. I §5; Milnor 1965, §5), consumed by DeRhamCohomologyAndDuality and HeegaardFloer; the changed line records that LinkDiagrams' relative ambient extension rests on the flows of 3.2–3.5. Rests on this README's References and consumer list, and LinkDiagrams §2.5.

Scope: mainstream mathematics — Lee, Introduction to Smooth Manifolds (Springer GTM 218, 2012/2013) and Bott–Tu, Differential Forms in Algebraic Topology (Springer GTM 82, 1982), both verified on Crossref; Tu (Springer GTM 275, 2017) and Milnor (University Press of Virginia, 1965) as cited. The change adds no section, target or source.

## Not verifiable

- [Lee], GTM 218 (Springer): paywalled, not read. The changed line carries no theorem-level locator; 5.1's citation of [Lee, Prop. 15.24] is untouched text and was not re-read.
- That the head of #334 conflicts with this one in this folder is taken from the overlap data; no trial merge of the two heads was run. This head merges with main without conflict.

## Source issues

- none

## For the human reviewers

- none
