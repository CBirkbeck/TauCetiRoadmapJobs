# Review of GeometricTopology (pull request #3784 at ae42de6)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `f96367e`, and this round reads the pull request's title and description against the head. The previous review had no findings; its remark on the description (DehnSurgeryIntersectionGraphs spoken of as an open pull request) is repaired, and the description now agrees with the head and with `main` in every sentence that concerns this folder. Accepted with one small correction, on text the pull request does not touch, and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: GeometricTopology README, §8.5.1 (line 8875): Hatcher's Theorem 1.9 is on p. 14, not p. 18

The locator "Theorem 1.9, p. 18" sends a reader of Hatcher's *Notes on Basic 3-Manifold Topology* to the page that carries the fibration argument just before Proposition 1.12. Theorem 1.9 is stated on the page whose running head reads 14 (hatcher-3m lines 520 and 531; the running head 18 is at line 682). "p. 14" fixes it. The pull request does not change this text, so the fix belongs in a separate pull request.

## Previous findings

- The previous report had no findings (R). Its small corrections:
- C01 — repaired: the description now reads "DehnSurgeryIntersectionGraphs, on main, proves the filling form (its §6.2), and GeometricTopology 8.1 deduces the theorem on complements from it", and lists it among the roadmaps on main.
- C02 — not repaired (untouched text): "Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem 1.9, p. 18" at README line 8875; written again as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.5.2 remark: 5.4's cyclic surgery theorem is proved in GeometricTopologyPartII §9.1 from 8.6 | Part II §§8.4, 9.1 at this head (Part II changed since `f96367e`) | §9.1 *Needs:* still lists its §8.4 and GeometricTopology §8.6 with `TauCeti.GeometrizationConjecture`; statement: irreducible, torus boundary, not Seifert ⇒ Δ ≤ 1 | holds | none |
| 5.4 cyclic surgery theorem (cited by the changed paragraph) | T(2,3); unknot | T(2,3): p/q cyclic iff \|6q − p\| = 1, so 5 and 7; Δ(5,7) = \|5·1 − 7·1\| = 2 > 1, exterior Seifert, excluded; unknot: every 1/n gives S³, solid torus Seifert, excluded | holds; hypothesis needed | none |
| Description: "GeometricTopology 8.1 deduces the theorem on complements from" DehnSurgeryIntersectionGraphs §6.2 | README 8.1 at this head; `main` | README line 8478: "deduced below from the Gordon–Luecke filling theorem, whose proof is DehnSurgeryIntersectionGraphs §6.2"; the roadmap's folder is on `main` | description true | none |
| Description: the 8.5.2 edit, recorded as editorial | merge-base text against head; the record | 5 insertions, 1 deletion, all in the paragraph after 8.5.2's *Needs:*; *Needs:* ids identical; record `1b21549696d0 → fd0c5095e50c`, editorial, read as editorial | description true; kind right | none |
| 8.5.1, Hatcher Theorem 1.9 (C01) | the locator | statement at hatcher-3m line 531 under running head 14 (line 520); running head 18 at line 682 | statement right, page wrong | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `f96367e`.

- Change since `f96367e`: 0 lines in the folder; outside it only `TauCetiRoadmap/GeometricTopologyPartII/README.md`, the pull request's own. Nothing changed outside the pull request's two folders and its record file.
- Description against the head: every roadmap it calls "on main" has its folder on `main` (DehnSurgeryIntersectionGraphs, GraphManifolds, CerfTheory, SurfaceGroupCharacterVarieties, SchurWeyl, KleinianGroups, AlgebraicCurves, SmoothBundlesConnections, CharacteristicClasses, TangentialBordism, SchemeAndStackFoundations); the three it calls open (EquivariantKhovanovHomology, TanglesLongKnotsAndSatellites, FourDimensionalTorusSurgery) are open. It states that the pull request adds Part II and edits one paragraph of 8.5.2; no section, declaration or supplier of GeometricTopology is removed.
- Source locators checked against the text: 1 (Hatcher, Theorem 1.9). Seeded sample: none of its fifteen targets lies in a changed or affected passage.
- Library declarations opened: none new; `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved: GeometricTopologyPartII §§8.4 and 9.1 (this head); DehnSurgeryIntersectionGraphs §6.2 (main).
- Dependency check: `depcheck: 154 roadmaps, 809 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed.
- Elaboration of `Suggested.lean`: exit 0, 40 `declaration uses sorry` warnings, no other message.
- `metadata.toml`: `math.GT`, `core = true`. Merge-base README against head: 11 layers, none removed, retitled or added.
- Filed text: none found.

Overlap check: read DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, TanglesLongKnotsAndSatellites; the cyclic surgery theorem is stated in GeometricTopology 5.4 and proved only in GeometricTopologyPartII §9.1 (DehnSurgeryIntersectionGraphs proves the Gordon–Luecke filling theorem, §6.2, which 8.1 cites); nothing else the change touches is shared.

Source independence: changed passages only; no passage changed since `f96367e`, and the pull request's one paragraph of 8.5.2 is a pointer to another roadmap's section and reproduces no source text. Arrangement not compared, since no layer is added, removed or reordered.

Research link: the edited 8.5.2 is Whitten's theorem (Topology 26, 1987) that prime knots are determined by their groups, resting on the cyclic surgery theorem of Culler–Gordon–Luecke–Shalen (Ann. of Math. 125, 1987) and JSJ theory; from the README's 5.4 and 8.5.2 references.

Scope: mainstream mathematics — classical three-manifold and knot topology. The change adds no section, target or source. The theorems it concerns are Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987), and Whitten, Topology 26 (1987), both confirmed through Crossref by DOI.

## Filed text

Filed text: none found.

## Not verifiable

- The Cyclic Surgery Theorem in Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): paywalled and not in the roadmap's manifest, so 5.4's untouched statement was not read against it.

## Source issues

- none

## For the human reviewers

- none
