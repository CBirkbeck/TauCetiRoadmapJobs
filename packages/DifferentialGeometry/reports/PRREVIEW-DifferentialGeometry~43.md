# Review of DifferentialGeometry (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last reviewed head, and the pull request's title and description, read against this head, describe the folder's change correctly, including the two consumer entries the previous review asked them to name. There are no findings, no small corrections and no format notes. Nothing is left for a human to decide for this folder.

## Previous findings

- The review of `d83eb19` had no R-numbered findings.
- C01 — repaired: the description now says “DifferentialGeometry also lists SurfacesInFourManifolds as a consumer of orientations, flows, boundary orientation and faces, and KnottedSurfaceMovies as a consumer of orientations”, which is what README lines 3229–3232 list.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Description: consumer lists “now name LinkDiagrams where they named KhovanovHomology” | Folder diff against the merge base; KhovanovHomology README and Lean file at this head | Base entry: KhovanovHomology (2, 3.2, 3.3, 3.5); head entry: LinkDiagrams; KhovanovHomology names DifferentialGeometry 0 times | true | none |
| Description: SurfacesInFourManifolds consumes “orientations, flows, boundary orientation and faces” | README line 3230; SurfacesInFourManifolds contract, lines 1419–1422 | Listed {2, 3, 5.1, 5.5b}; contract {2, 3, 5.1, 5.5b}; difference ∅ | true | none |
| Description: KnottedSurfaceMovies “a consumer of orientations” | README lines 3231–3232; KnottedSurfaceMovies lines 194, 726–728 | Listed {2}; contract {2}; difference ∅ | true | none |
| Description: “LinkDiagrams consumes only GeometricTopology, DifferentialGeometry and ConformalMapping” | Roadmap headings of LinkDiagrams' supplier contracts, lines 975, 985, 991 | Three roadmap suppliers found: exactly those three | true | none |
| §5.1 outward-first boundary orientation, cited by the consumer entries | Half-plane x ≥ 0 with the standard orientation, outward normal −e₁ | det(−e₁, e₂) = −1; det(−e₁, −e₂) = +1; induced tangent −e₂ | sign as stated | none |

Rows for untouched statements stand as in the previous review, of `d83eb19`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, line 3229 | LinkDiagrams, consuming Layer 2, §§3.2, 3.3, 3.5 and Layer 5's boundary orientation | yes | yes | Its contract, lines 985–989; consumer, not supplier |
| Downstream consumers, line 3230 | SurfacesInFourManifolds, consuming Layers 2–3 and §§5.1, 5.5b | yes | yes | Its lines 1419–1422; consumer, not supplier |
| Downstream consumers, lines 3231–3232 | KnottedSurfaceMovies, consuming Layer 2 | yes | yes | Its lines 194, 726–728; consumer, not supplier |

- Zero changed lines in the folder since `d83eb19`; against the merge base, ten lines of the consumer list (6 insertions, 4 deletions), no heading, layer or Lean declaration removed, added or restated. Nothing changes outside the pull request's own folders and its fingerprint record.
- Title and description read sentence by sentence against the head: five sentences bear on this folder (the repointing list, the consumer-list sentence, the added-consumers sentence, LinkDiagrams' suppliers, the editorial classification); 0 contradicted, 0 changes of the folder left unstated. The live description was confirmed to carry the same text at this head. The generated merge-order block names revision #334 for this folder.
- Cross-roadmap citations resolved: 3 consumer contracts (table above); KhovanovHomology names DifferentialGeometry 0 times at this head, as the description says of its dropped contract.
- Fingerprint: one unit, DifferentialGeometry.210, recorded and read as editorial; the consumer list alone changed, no hypothesis or conclusion.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Rerun dependency output: `depcheck: 84 roadmaps, 337 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Rerun section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DifferentialGeometry/Suggested.lean` gave 36 `declaration uses sorry` warnings and nothing else. No signature changed; signature and one-tactic probes were not repeated. Seeded sample: no sampled target lies in a changed passage; 0 source locators and 0 library declarations needed checking.
- Filed text: none found.

Overlap check: the audit of DeRhamCohomologyAndDuality, RiemannianGeometry and ContactGeometry stands from the earlier reviews; nothing shared is added. LinkDiagrams, SurfacesInFourManifolds and KnottedSurfaceMovies consume orientations, flows, boundary orientation and faces, which DifferentialGeometry owns.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed. Largest share remains [Lee], 59 of 61 bracketed locators as recorded previously; contents comparison not repeated because no layer was added, removed or reordered.

Research link: layers 8–10 reach the de Rham theorem, Poincaré duality and degree theory (Lee 2013; Bott–Tu 1982, Ch. I §5; Milnor 1965, §5), consumed by DeRhamCohomologyAndDuality and HeegaardFloer; the changed line records that LinkDiagrams' relative ambient extension rests on the flows of 3.2–3.5. Rests on this README's References and consumer list, and LinkDiagrams §2.5.

Scope: mainstream mathematics — Lee, Introduction to Smooth Manifolds (Springer GTM 218, 2012/2013) and Bott–Tu, Differential Forms in Algebraic Topology (Springer GTM 82, 1982), both verified on Crossref; Tu (Springer GTM 275, 2017) and Milnor (University Press of Virginia, 1965) as cited. The change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- [Lee], GTM 218 (Springer), remains unread behind a paywall; no source locator changed, so no renewed source check was needed.
- The reported conflict with revision #334 was not trial-merged; the description's merge-order block says that whichever merges second is rebased onto the first.

## Source issues

- none

## For the human reviewers

- none
