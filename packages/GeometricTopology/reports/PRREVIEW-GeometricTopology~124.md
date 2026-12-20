# Review of GeometricTopology (pull request #3784 at 508203d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `328cbd6`. The checked material is the one paragraph of 8.5.2 that changed. Its *Needs:* list is unchanged word for word. The remark that the section takes neither geometrization nor closed hyperbolization as a premise now stands outside that list, as the rules for needs require. The new pointer agrees with GeometricTopologyPartII §§8.4 and 9.1 at this head: they prove 5.4's cyclic surgery theorem from 8.6's statement of geometrization. The change is classified as editorial, which is right, and main's fingerprint check accepts the record. The roadmap is accepted with two small corrections, neither blocking. One is about the fingerprint record once DehnSurgeryIntersectionGraphs merges first. The other is a wrong page in untouched text of 8.5.1. There are no format notes and nothing is left for a human to decide.

## C01 — The fingerprint record for 8.5.2 will classify nothing once DehnSurgeryIntersectionGraphs has merged

The description orders DehnSurgeryIntersectionGraphs before this pull request, and that pull request also edits GeometricTopology. It rewrites the opening overview, which every section's fingerprint includes. It also rewrites 8.5.2's own knot-equivalence paragraph: "(proved in GeometricTopology, Part II)" becomes "(proved in DehnSurgeryIntersectionGraphs §6.2)". An entry in `goals/fingerprint-changes/GeometricTopology-3d450f31.toml` binds to a single transition, here `476e3cbe1d25 → 5a789ff262a9` (goals/README.md, "Changes to what a section requires"). After that merge, 8.5.2 has a different fingerprint on `main`, and a different one again on the merge of this pull request. The goals check will then report 8.5.2 as unclassified and this file's entry as classifying nothing. After rebasing, rerun `check_fingerprint_changes.py --base main` and put the two fingerprints it prints into the entry. The kind stays `editorial`.

## C02 — Untouched text: GeometricTopology README, §8.5.1 (line 8736): Hatcher's Theorem 1.9 is on p. 14, not p. 18

The locator "Theorem 1.9, p. 18" sends a reader of Hatcher's *Notes on Basic 3-Manifold Topology* to the page of Proposition 1.12. Theorem 1.9 (a minimal family of disjoint incompressible tori cutting a compact irreducible orientable 3-manifold into atoroidal and Seifert pieces, unique up to isotopy) is stated on printed p. 14 of the version on Hatcher's own page, and its proof begins on p. 21. Changing it to "p. 14" fixes it. This change does not touch the text, so the fix belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.5.2, new paragraph: no geometrization or closed hyperbolization premise | its *Needs:* ids against Layer 7 and 8.6 | needs 4.x, 5.1–5.2, 5.4, 6.2, 8.1–8.5.1, 8.3.1, 11.2; none in Layer 7 or 8.6; base and head lists identical | holds | none |
| 8.5.2, new paragraph: 5.4 proved in GeometricTopologyPartII §9.1 from 8.6 | GeometricTopologyPartII §§8.4, 9.1 at this head | §9.1 needs §8.4 and GeometricTopology 8.6; §8.4 derives torus-boundary hyperbolicity from 8.6's statement by doubling | holds | none |
| 5.4 cyclic surgery theorem (cited by the change) | unknot; T(2,3); (−2,3,7) pretzel; 4₁ | unknot ∞, 1/2: Δ = 2, Seifert, excluded; T(2,3) 5, 7: Δ = 2, Seifert, excluded; pretzel 18, 19: Δ = 1; 4₁: only ∞ | holds; hypothesis needed | none |
| 8.6 geometrization (cited); pinned `TauCeti.GeometrizationConjecture` | T³; Weeks; Anosov torus bundle; S¹ × S² | T³ empty family, Seifert; Weeks empty, hyperbolic; Anosov: fibre torus, T² × (0,1) Seifert; S¹ × S² fails sphere-bounds-ball | holds (closed case, as 8.6 says) | none |
| 8.5.2 statement (section whose remark changed) | trefoil and mirror; granny and square; unknot | trefoil/mirror: groups ≅, σ ∓2, exteriors homeomorphic; granny/square: same group, abs. σ 4 vs 0, composite; unknot ℤ, handled in 8.1 | holds | none |
| 8.5.1, Hatcher Thm 1.9 (C02) | the locator; Hopf link exterior | Thm 1.9 on printed p. 14 (hatcher-3m lines 520, 531); p. 18 has Prop. 1.12 (line 703); T² × I empty family | statement right, page wrong | C02 |
| Fingerprint record of 8.5.2 (C01) | main's check on a copy of this head, base 328cbd6 | now: 1 section, 1 editorial, 0 unclassified, 0 problems; DehnSurgeryIntersectionGraphs edits GT opening and 8.5.2 | valid now, stale after that merge | C01 |

- Source locators checked against the text: 1 (Hatcher, Theorem 1.9, against hatcher-3m lines 520, 531, 703, 827). Venues confirmed through Crossref: Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987), no. 2, 237; Whitten, Topology 26 (1987), no. 1, 41–44.
- Seeded sample: none of its fifteen targets falls in the changed or affected passages. Only 8.5.1, which 8.5.2 consumes, was opened, for its Hatcher locator (C02).
- Library declarations opened: `TauCeti.GeometrizationConjecture` (TauCeti/LowDimTopology/Geometrization.lean, closed orientable connected smooth 3-manifolds in which every locally flat 2-sphere bounds a ball, which matches 8.6), and `cyclic_surgery_theorem` in this roadmap's `Suggested.lean`, which is unchanged.
- Cross-roadmap citations resolved: GeometricTopologyPartII §§8.4 and 9.1 (this head). At the DehnSurgeryIntersectionGraphs head, GT's opening, 5.3, 8.1, 8.5.2, the scope and the `Suggested.lean` docstring all move the proof of Gordon–Luecke to that roadmap, so GT's ownership statements are consistent after the stated merge order. The GeometrizationAndItsConsequences head cites GeometricTopologyPartII for the torus-boundary hyperbolicity.
- Five other open pull requests change GeometricTopology. All of them leave 8.5.2's *Needs:* paragraph as on `main`, so none conflicts with this paragraph. The stated order puts DehnSurgeryIntersectionGraphs first, and it merges cleanly with this one.
- Dependency check: `depcheck: 51 roadmaps, 184 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 38 `declaration uses sorry` warnings, no other message.
- Merge-base README against head: 11 layers, none removed, retitled or added; no heading or Lean declaration changed. Downstream-use check not run, since this is an incremental review.

Overlap check: read the scope of GeometrizationAndItsConsequences and DehnSurgeryIntersectionGraphs. Searched TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, GraphManifolds and TeichmullerGeometry (and every roadmap on main and at the open heads) for the cyclic surgery theorem. Shared objects: the cyclic surgery theorem, stated in GeometricTopology 5.4 and proved only in GeometricTopologyPartII §9.1; and the statement of geometrization, owned by GeometricTopology 8.6 on the pinned Tau Ceti declaration, which GeometrizationAndItsConsequences proves. Nothing else touched by the change is shared.

Source independence: changed passages only. One passage (the new paragraph of 8.5.2) was compared; it reproduces no source text, and its only content is a pointer to another roadmap's sections. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the README presents its end theorems as resolved problems from Kirby's list and classical three-manifold theorems. The edited 8.5.2 is Whitten's theorem (Topology 26, 1987) that prime knots are determined by their groups, which rests on the cyclic surgery theorem of Culler–Gordon–Luecke–Shalen (1987) and on JSJ theory. This rests on the README's motivation and 8.5.2's references.

Scope: mainstream mathematics — classical three-manifold and knot topology. The change adds no section, target or source. The theorems it concerns are Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987), and Whitten, Topology 26 (1987), both confirmed through Crossref by DOI.

## Not verifiable

- The Cyclic Surgery Theorem in Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): the paper is paywalled at JSTOR and is not in the roadmap's manifest. Only the venue was confirmed, so the statement in 5.4 was not read against it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders flagged `goals/fingerprint-changes/GeometricTopology-3d450f31.toml`. That file is the record classifying the change to 8.5.2 as editorial. Main's README ("Changing a section") and CONTRIBUTING require it in the same pull request as any change to an existing section.

## Source issues

- none

## For the human reviewers

- none
