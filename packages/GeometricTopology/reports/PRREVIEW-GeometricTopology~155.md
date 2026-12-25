# Review of GeometricTopology (pull request #3784 at f96367e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `d6212b7`. The previous review had no findings; its reminder about the fingerprint record is settled at this head, and its remark on a page number in untouched text still stands. The change is one paragraph of 8.5.2: the *Needs:* list is word for word that of `main`, the remark about geometrization now stands outside it, and its pointer agrees with GeometricTopologyPartII §§8.4 and 9.1 at this head, which prove 5.4's cyclic surgery theorem from geometrization as 8.6 states it. Accepted with two small corrections, neither blocking, and no format notes; nothing is left for a human to decide.

## C01 — The description still speaks of DehnSurgeryIntersectionGraphs as an open pull request that will revise GeometricTopology 8.1

The description says "The DehnSurgeryIntersectionGraphs pull request, which merges first, proves the filling form (its §6.2) and revises GeometricTopology 8.1 … on main, GeometricTopology 8.1 leaves that deduction to Part II", and lists DehnSurgeryIntersectionGraphs among "the open sibling roadmaps". DehnSurgeryIntersectionGraphs is on `main` now, and 8.1 on `main` and at this head already reads "the third is deduced below from the Gordon–Luecke filling theorem, whose proof is DehnSurgeryIntersectionGraphs §6.2" (README line 8477); 8.5.2's knot-equivalence paragraph says the same. A reader of the description would look for a deferral to Part II in 8.1 that is no longer there. Text that would be right: "DehnSurgeryIntersectionGraphs, on main, proves the filling form (its §6.2), and GeometricTopology 8.1 deduces the theorem on complements from it", with DehnSurgeryIntersectionGraphs moved to the suppliers on main.

## C02 — Untouched text: GeometricTopology README, §8.5.1 (line 8875): Hatcher's Theorem 1.9 is on p. 14, not p. 18

The locator "Theorem 1.9, p. 18" sends a reader of Hatcher's *Notes on Basic 3-Manifold Topology* to the page of Proposition 1.12. Theorem 1.9 is stated on the page whose running head reads 14. "p. 14" fixes it. The change does not touch this text, so the fix belongs in a separate pull request.

## Deferred findings

- D01 — resolved: the record's two fingerprints were redone after the merge of main; the goals check reads the 8.5.2 entry as editorial, with no problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.5.2, new paragraph: the section takes no geometrization or closed hyperbolization premise | its *Needs:* ids against Layer 7 and 8.6 | needs 4.1, 4.3.4, 4.4, 4.9, 4.11, 5.1–5.2, 5.4, 6.2, 8.1–8.5.1, 8.3.1, 11.2; none is 8.6 or Layer 7; list identical to merge base | holds | none |
| 8.5.2, new paragraph: 5.4 proved in GeometricTopologyPartII §9.1 from 8.6 | GeometricTopologyPartII §§8.4, 9.1 at this head | §9.1 needs its §8.4 and GeometricTopology 8.6; §8.4 doubles M̄ along ∂M̄ and applies the closed statement of 8.6 | holds | none |
| 5.4 cyclic surgery theorem (cited by the change) | T(2,3); unknot | T(2,3): cyclic at ∞, 5, 7; Δ(5,7) = 2 > 1, exterior Seifert, excluded; unknot: ∞ and 1/2 both S³, Δ = 2, solid torus Seifert, excluded | holds; hypothesis needed | none |
| 8.4 of Part II as used: torus-boundary, atoroidal, not Seifert ⇒ hyperbolic | T² × I; solid torus | T² × I: Seifert, excluded; solid torus: Seifert, excluded; so ∂M̄ incompressible and the double is irreducible | holds | none |
| 8.6 geometrization (cited); pinned `TauCeti.GeometrizationConjecture` | T³; S¹ × S² | T³: empty torus family, Seifert; S¹ × S²: not irreducible, outside hypothesis; README and pin both closed orientable irreducible | holds | none |
| 8.5.2 statement (section whose remark changed) | trefoil and mirror; granny and square | trefoil: groups ≅, σ = ∓2, equal up to reflection; granny/square: same group, abs. σ 4 vs 0, composite, excluded | holds | none |
| Fingerprint kind of 8.5.2 | text on main against head | statement, hypotheses, conclusion and *Needs:* ids identical; only the remark moved and gained a pointer; `1b21549696d0 → fd0c5095e50c` read as editorial | editorial is right | none |
| 8.5.1, Hatcher Thm 1.9 (C02) | the locator | Thm 1.9 under running head 14 (hatcher-3m lines 520, 531); running head 18 carries Prop. 1.12 (lines 682, 703) | statement right, page wrong | C02 |

- Previous review: no findings to repair. Its C01 (the fingerprint record, deferred as D01) is repaired at this head; its C02 is kept as C02 (untouched text).
- Source locators checked against the text: 1 (Hatcher, Theorem 1.9: hatcher-3m lines 520, 531, 682, 703). Seeded sample: none of its fifteen targets lies in the changed or affected passages.
- Library declarations opened: `TauCeti.GeometrizationConjecture` (TauCeti/LowDimTopology/Geometrization.lean); `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved: GeometricTopologyPartII §§8.4 and 9.1 (this head); DehnSurgeryIntersectionGraphs §6.2 and its scope paragraph on the cyclic surgery theorem (main).
- Dependency check: `depcheck: 138 roadmaps, 692 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed.
- Elaboration of `Suggested.lean`: exit 0, 40 `declaration uses sorry` warnings, no other message.
- Merge-base README against head: 11 layers, none removed, retitled or added; no heading or declaration changed. Nothing changed outside the pull request's own folders and its record file. Downstream-use check not run (review of a change).
- Filed text: none found.

Overlap check: read DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, TanglesLongKnotsAndSatellites; the cyclic surgery theorem is stated in GeometricTopology 5.4 and proved only in GeometricTopologyPartII §9.1 (DehnSurgeryIntersectionGraphs says it does not prove it); nothing else the change touches is shared.

Source independence: changed passages only; 1 passage (the new paragraph of 8.5.2) compared, none shared: it is a pointer to another roadmap's section and reproduces no source text. Arrangement not compared, since no layer is added, removed or reordered.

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
