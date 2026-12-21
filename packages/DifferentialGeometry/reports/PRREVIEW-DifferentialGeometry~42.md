# Review of DifferentialGeometry (pull request #7229 at d83eb19)
**Verdict:** accepted

**Summary.** Accepted: the changed consumer entries agree with the consumers' supplier contracts, and the previous correction is repaired. There are no blocking findings, one small correction to the pull request description, and no format notes. No additional question needs a human decision for this folder.

## C01 — The description omits the two added consumer entries

The description reports the replacement of KhovanovHomology by LinkDiagrams but leaves out the other changes to this folder. In `TauCetiRoadmap/DifferentialGeometry/README.md`, lines 3230–3232, the head also adds SurfacesInFourManifolds and KnottedSurfaceMovies. After the sentence beginning “The lists of consumers in DifferentialGeometry and GeometricTopology now name LinkDiagrams”, add: “DifferentialGeometry also lists SurfacesInFourManifolds as a consumer of orientations, flows, boundary orientation and faces, and KnottedSurfaceMovies as a consumer of orientations.”

## Previous findings

- The review of `84327cd` had no R-numbered findings.
- C01 — repaired: README lines 3230–3232 now list SurfacesInFourManifolds with Layers 2–3 and §§5.1, 5.5b, and KnottedSurfaceMovies with Layer 2. Both agree with their supplier contracts at this head.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| SurfacesInFourManifolds consumer entry, line 3230 | Its supplier contract, README lines 1419–1422 | Listed: {2, 3, 5.1, 5.5b}; consumed: {2, 3, 5.1, 5.5b}; symmetric difference: ∅ | agrees | none |
| KnottedSurfaceMovies consumer entry, lines 3231–3232 | Its §1.2 needs and supplier contract, README lines 194, 726–728 | Listed: {2}; consumed: {2}; symmetric difference: ∅ | agrees | none |
| §5.1 outward-first orientation, cited by the changed entry | Half-plane x ≥ 0, standard orientation | det(−e₁,e₂)=−1; det(−e₁,−e₂)=+1; induced tangent is −e₂ | outward-first sign agrees | none |
| §5.5b abstract boundary, cited by the changed entry | Quadrant at (0,0), (0,1), (1,1) | Zero-coordinate counts: 2,1,0; boundary fibres: 2,1,0 | retains both corner germs | none |

Untouched statements' rows stand as in the previous review, of `84327cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, line 3230 | SurfacesInFourManifolds, consuming Layers 2–3 and §§5.1, 5.5b | yes | yes | Its README lines 322, 1097, 1139, 1419–1422; consumer, not supplier |
| Downstream consumers, lines 3231–3232 | KnottedSurfaceMovies, consuming Layer 2 | yes | yes | Its README lines 194, 726–728; consumer, not supplier |

- Ten changed lines since `84327cd`: consumer bookkeeping only; no section, target, source, supplier or Lean declaration added or removed. No changes outside the pull request's named folders and fingerprint record.
- Cross-roadmap checks: both new consumer contracts resolved; retained LinkDiagrams references resolve in its README lines 518–519, 538–558, 726, 752–762, 789, 985–988. KhovanovHomology names DifferentialGeometry zero times in README and Suggested.lean.
- Fingerprint: DifferentialGeometry.210 is correctly editorial; comparing main's consumer list with the head changes no required theorem, hypothesis or conclusion.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check. Independently rerun dependency output: `depcheck: 66 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Independently rerun section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on Suggested.lean passed with 36 `declaration uses sorry` warnings only. Zero changed signatures; signature and one-tactic probes were not repeated.
- Seeded sample: zero sampled targets intersect the changed consumer entries; zero new source locators or library declarations required checking. The title and description correctly describe a revision of this folder; the omitted consumer additions are C01. The merge-order block addresses shared-folder revision #334.
- Filed text: none found.

Overlap check: the prior audit of DeRhamCohomologyAndDuality, RiemannianGeometry and ContactGeometry stands; no object is added. Read the new consumer contracts: DifferentialGeometry owns orientations, flows, boundary orientation and faces; SurfacesInFourManifolds and KnottedSurfaceMovies consume them. No new ownership conflict.

Source independence: changed passages only; 0 passages compared with 0 sources: the changes contain consumer names and section numbers, with no source wording or reused material. Largest share remains [Lee], 59 of 61 bracketed locators as recorded previously; contents comparison not repeated because no layer changed order or scope.

Research link: layers 8–10 reach the de Rham theorem, Poincaré duality and degree theory (Lee 2013; Bott–Tu 1982, Ch. I §5; Milnor 1965, §5), consumed by DeRhamCohomologyAndDuality and HeegaardFloer; the changed line records that LinkDiagrams' relative ambient extension rests on the flows of 3.2–3.5. Rests on this README's References and consumer list, and LinkDiagrams §2.5.

Scope: mainstream mathematics — Lee, Introduction to Smooth Manifolds (Springer GTM 218, 2012/2013) and Bott–Tu, Differential Forms in Algebraic Topology (Springer GTM 82, 1982), both verified on Crossref; Tu (Springer GTM 275, 2017) and Milnor (University Press of Virginia, 1965) as cited. The change adds no section, target or source.

## Not verifiable

- [Lee], GTM 218 (Springer), remains unread behind a paywall; the changes introduce no source locator and require no renewed source verification.
- The reported conflict with revision #334 was not trial-merged; the description explicitly requires whichever merges second to rebase.

## Source issues

- none

## For the human reviewers

- none
