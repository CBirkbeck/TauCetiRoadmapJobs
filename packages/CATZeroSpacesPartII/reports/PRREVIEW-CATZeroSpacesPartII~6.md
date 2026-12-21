# Review of CATZeroSpacesPartII (pull request #7160 at 995f486)
**Verdict:** accepted

**Summary.** Accepted: the previous dependency-citation finding is repaired, and no new blocking defect was found in the changes. One nonblocking correction remains: mark this geometry roadmap as core; there are no format notes. The earlier limitations concerning Bridson–Haefliger's unavailable text and the layer arrangement remain for human review.

## C01 — The geometry roadmap is missing its core designation

Workers choosing core mathematics will skip this roadmap. `TauCetiRoadmap/CATZeroSpacesPartII/metadata.toml`, line 1, contains only `topic = "math.MG"`; the subject is metric geometry, which the main README's “Filing a roadmap” section includes among the core areas. Add `core = true`. This is an unchanged metadata omission, not a blocking finding of this incremental review.

## Previous findings

- R01 — repaired: all sixteen dictionary citation lines now put the roadmap name directly before the section sign; §8.1, line 831, yields supplier sections 1.1, 1.2, 2.1, 2.2 and 5.1. Both dependency summaries agree with the section needs.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2, cited by the revised Layer 2 dependencies: directions carry the angle metric | Opposite rays in ℝ; distinct tripod legs | Both give arccos((s²+t²−(s+t)²)/(2st)) = arccos(−1) = π; sphere and tripod direction distances are π. | Supplier's angle metric matches; the chordal value 2 would not. | Citation and dependency summary repaired. |
| §8.1 local cone identification, whose supplier citation R01 concerned | Unit square tiling at a vertex; orthogonal rays, r = s = 1/4 | ε = 1; cone distance √(1/16+1/16−2·1/16·cos(π/2)) = √2/4, equal to Euclidean distance. | Radius 1/4 lies inside the stated ball of radius 1/2. | Five supplier sections are now read. |

The rows for untouched statements stand as in the previous review, of `36b3bf4`.

Supplier locations below refer to `TauCetiRoadmap/<roadmap>/README.md`. The two dictionaries were read at #6414 (`03c1044`) and #6314 (`53b7c0e`); the other suppliers were read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PolyhedralAndCubicalComplexesDictionary §1.1 | yes | yes: model spaces and their segments | Comparison theorems remain here. |
| 2.2; Layer 2 dependencies | LengthSpacesAndPointedLimitsDictionary §3.1 | yes | yes: AngleSphere and angle metric | No curvature bound imposed by this input. |
| 3.3 | CATZeroSpaces §§2.1, 3.1 | yes | yes: Busemann convexity and geodesic convexity | Main supplier unchanged. |
| 3.3 | LengthSpacesAndPointedLimitsDictionary §2.1 | yes | yes: positive metric rescaling | Applies to the stated metric-space case. |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §1.1 | yes | yes: models and segments | Includes dimension zero. |
| 3.4 | ContinuumRandomTrees §1.3 | yes | yes: geodesic four-point characterization | Main supplier unchanged. |
| 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes | yes: Euclidean cone and sphere-cone identification | κ = 0 input. |
| 5.1 | PolyhedralAndCubicalComplexesDictionary §1.1 | yes | yes: spherical and hyperboloid models | General κ construction remains here. |
| 5.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes | yes: Euclidean cones and their metric | Product comparison remains here. |
| 8.1 | PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 5.1 | yes | yes: models, cells, gluing, string metric, links | Local cone theorem remains here. |
| 8.2 | PolyhedralAndCubicalComplexesDictionary §§2.1–2.2, 3.1–3.2 | yes | yes: complexes, strings, simplices, subdivision | Subdivision preserves string distance. |
| 8.3 | PolyhedralAndCubicalComplexesDictionary §§2.2, 3.1, 4.1, 7.3 | yes | yes: string metric, simplicial and cubical carriers, d₂ | Dictionary cites, rather than owns, Bridson's theorem. |
| Layer 8 dependencies | PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 3.1–3.2, 4.1, 5.1, 7.3 | yes | yes: union of the three section-level lists | Replaces the broader layer citation. |
| 9.1 | PolyhedralAndCubicalComplexesDictionary §5.1 | yes | yes: geometric links and their gluing | Link criterion remains here. |
| 9.3 | PolyhedralAndCubicalComplexesDictionary §§3.1, 3.4 | yes | yes: simplicial and flag complexes, full subcomplexes | CAT(1) criterion remains here. |
| 9.4 | PolyhedralAndCubicalComplexesDictionary §§3.4, 4.1, 5.2, 6.3, 7.1–7.3 | yes | yes: cubes, links, combinatorial local isometries, NPC/CAT(0), metrics | No dimension restriction on supplied carriers. |
| 13.5 | FreeGroupsAndLimitGroups §§4.2, 4.7 | yes | yes: fundamental group and Bass–Serre tree | Main supplier unchanged. |
| 13.5 | PolyhedralAndCubicalComplexesDictionary §§4.1, 6.3, 7.2 | yes | yes: products, cubical coverings, universal covers and deck actions | Metric gluing remains here. |
| 14.1 | PolyhedralAndCubicalComplexesDictionary §§2.1, 3.1–3.2 | yes | yes: weak complexes and barycentric subdivision | Supports multiple incidences. |
| 14.4 | PolyhedralAndCubicalComplexesDictionary §§3.2, 5.1 | yes | yes: subdivision and geometric links | Local developments remain here. |

- Source locators: 0 added or changed; no mathematical statement changed. The seeded §§8.1, 8.3 and 9.4 intersect the diff only through their supplier citations, resolved above.
- Cross-roadmap citations: all 16 repaired dictionary citation lines, the two dependency summaries, and the other suppliers of their sections were checked; 20 table rows record the resolutions.
- Library declarations reopened: 0; `Suggested.lean` is unchanged. No new signature, binder or one-tactic-padding question arises from this diff.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CATZeroSpacesPartII/Suggested.lean` exited successfully with 23 `sorry` warnings and no others.
- Automatic gate: every check passed, including the targeted build, dependency, section and supplier-gap checks; no failed check was set aside.
- Dependency rerun: `depcheck: 64 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section rerun: `sections: 0 finding(s) against 5cf9e1bdf930 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it explicitly resolves the two dictionaries at #6414 (`03c1044`) and #6314 (`53b7c0e`). The repository's citation reader independently returns all five dictionary ids from §8.1, line 831.
- Pull request title and description agree with this head, including the standard citation form and the two earlier suppliers; no change outside this folder, and the worktree remains unchanged.

Overlap check: read PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, RightAngledArtinGroupsAndSpecialCubeComplexes, CoarseGeometryOfGroupsDictionary, CATZeroSpaces and RiemannianGeometry. Ownership is unchanged: the dictionaries own complex carriers, cones and boundary notions; CATZeroSpaces owns convexity; RiemannianGeometry owns smooth comparison; this roadmap owns the metric link criterion and gluing used by the cubical consumers. No new object or competing ownership is introduced by this diff.

Source independence: changed passages only; 16 citation lines and two dependency summaries inspected, with 0 source-text comparisons because no source-based mathematical wording changed. BH99 retains the largest share, 217 of about 260 locators as recorded previously; its text and contents remain unreadable. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Agol (Doc. Math. 18, 2013), proof of Theorem 3.1, makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger's theorem: Layers 9, 13 and 14 here. Leary (J. Topol. 6, 2013), Appendices A–C, gives the flag and cube criteria in every dimension. Rests on Agol13 lines 181–184 and Leary13 lines 1207–1299.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren der mathematischen Wissenschaften, Springer, 1999, and Leary, Journal of Topology 6 (2013), 251–284; both venues verified from the Crossref records of their DOIs. No cited source is the pull request author's.

## Not verifiable

- BH99 text and contents remain unavailable: the earlier legal-source search reached the paywalled Springer edition. No new source or locator requires retrieval; the earlier question concerning §7.1 against BH II.4.14 remains unverified.

## Source issues

- none

## For the human reviewers

- Not tested: Bridson–Haefliger carries 217 of about 260 locators, and neither its text nor its contents page could be read. Its wording was not compared with the README.
- Arrangement: Layers 9–13 cite BH II.5, II.6, II.7, II.8, II.11 in that order; no *Needs:* line puts Layers 10–12 before Layer 13. The first round asked to move them; the head keeps the order.
