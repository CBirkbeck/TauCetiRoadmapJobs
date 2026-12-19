# Review of DiagrammaticCoherence (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `992c940`. Accepted. The change repoints every citation of the old "KhovanovHomology G" to the section of LinkDiagrams (added by the same pull request) that now states the material. Each repointed citation was read against LinkDiagrams §§2.1 and 2.4–2.6 at this head, and the crossing-sign convention of §1.4 was recomputed against LinkDiagrams §2.1 (determinant 2π > 0, positive on both sides). No layer, section or statement is removed or altered, and the dependency and section checks are clean. Two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — §1.4 compares its crossing with LinkDiagrams §2.1 and GeometricTopology Layer 4 and builds a dictionary to their plane pictures, but its *Needs:* line names neither

Someone scheduling §1.4 from its *Needs:* line would not see that the crossing dictionary rests on the plane realizations and sign rule of LinkDiagrams §2.1 and on GeometricTopology's presentations. The body, in lines this change rewrites, says "Compare its right-handed sign with LinkDiagrams §2.1 and GT's crossing conventions" (line 548) and constructs "the dictionary to native positive Artin generators and LinkDiagrams §2.1/GeometricTopology Layer 4 supported plane pictures" (lines 596–597). The *Needs:* line (lines 618–619) lists only §§0.1–0.3, 1.1–1.3 and PivotalSpherical Layer 10.

The Layer 1 Dependencies (line 713) do name LinkDiagrams §2.1, so the edge exists at the level of the layer, and the same omission stood on `main` with "Khovanov G". Appending "LinkDiagrams §2.1 and GeometricTopology Layer 4 for the crossing-sign comparison and the plane-picture dictionary" to the *Needs:* line would close it.

## C02 — The DifferentialGeometry/MorseTheory row says LinkDiagrams' common floor also uses Sard and the Morse normal forms from these suppliers; LinkDiagrams takes only the flows from them

The rewritten row of the boundary table (line 1337) says that DifferentialGeometry Layers 3 and 10.2 and MorseTheory M1 and M3 "Supply flows, Sard, Morse normal forms and approximation at their actual hypotheses, also used by LinkDiagrams' common floor". LinkDiagrams §2.4 takes Sard from Tau Ceti's `TauCeti.interior_image_criticalPoints_eq_empty`; its *Needs:* lines and its supplier contracts name DifferentialGeometry Layers 2, 3 (§§3.2, 3.3, 3.5) and 5 only, and never DifferentialGeometry §10.2 or MorseTheory. A wording that is true: "…, of which LinkDiagrams' common floor also uses the flows (DifferentialGeometry §§3.2, 3.3, 3.5)".

## N01 — The paragraph "From TauCetiRoadmap.LinkDiagrams" writes the supplier's sections without its name, and this roadmap has a §2.1 of its own

Lines 1400–1405 write "§2.4", "§2.5" and "§§2.1 and 2.6"; this README's own §2.1 is the planar comparison. "LinkDiagrams §2.4", "LinkDiagrams §2.5" and "LinkDiagrams §§2.1 and 2.6" would exclude the other reading.

<details><summary>What was checked</summary>

- Previous review (same head, accepted with no finding): its two small corrections and its format note were re-read against this head and still stand as written above; nothing has changed since.
- The 27 changed lines are citation rewrites in the overview, §§1.1–1.5, the Layer 1 Dependencies, §8.2, the Layer 8 Dependencies, the consumers' order paragraph, the boundary table and the supplier contracts. No line of this folder mentions KhovanovHomology any more. Headings at the merge base and at the head are identical (9 layers).
- Of the seeded sample the change touches §§1.1–1.5 and 8.2, and only their supplier citations; their source locators lie in unchanged lines and were not reopened.
- Automatic checks: all passed. Dependency check: 52 roadmaps, 183 edges, 0 problems (no UPWARD or CYCLE line). Section check: 0 findings against the merge base. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean` (unchanged, declares nothing): exit 0, no message.
- The pull request's text agrees with this folder's change: the citations are repointed and the roadmap takes its plane geometry from LinkDiagrams instead of KhovanovHomology.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 positive crossing against LinkDiagrams §2.1's sign rule | paths `(−cos πt,t,sin πt)`, `(cos πt,t,−sin πt)` at t=½ | DC: velocities (π,1,0) at z=1 (over), (−π,1,0) at z=−1; det=π·1−1·(−π)=2π>0. LD: positive iff det(over,under)>0; Check det((1,0),(0,1))=1 | Agree, +1 | None |
| §1.4 depth reversal against LinkDiagrams §2.1 | z ↦ −z | DC: over/under swap, det((−π,1),(π,1))=−2π, exponent −1, writhe −1. LD Check: exchanging heights gives negative | Agree | None |
| §1.3 dimension count on the floor of LinkDiagrams §2.4 | one-parameter family, 2 and 3 sheets | tangency: domain 1+2=3, codim 2+1=3 → isolated; triple point: 1+3=4, codim 4 → isolated; 4 sheets: 5 < 6 → empty | Consistent with §2.4's fixed sheet bound and multijet evaluation | None |
| §§1.1–1.2 hypotheses retained from LinkDiagrams §2.5 | constant family; empty family | velocity 0 → identity diffeotopy; no component → identity. LD §2.5 states fixed open germs, one compact spatial support, finite-time confinement | DC's three retained hypotheses are the ones stated | None |
| §1.2 "LinkDiagrams §§2.1 and 2.6 supply the closed-link polygonal–smooth comparison" | circle; interval with one coupon | circle: 0 boundary points, inside LD's closed links; interval+coupon: 2 endpoints and a marked 2-cell, outside | "Neither alone supplies" the relative statement holds | None |
| §8.2 ordinary-knot normalization via LinkDiagrams §2.6 | unknot; scalar twist θ=2, d=3, one positive curl | unknot: d⁻¹·d=1; curl: d⁻¹·θ⁻¹·(θ·d)=(1/3)(1/2)(6)=1; negative curl: (1/3)(2)(3/2)=1 | First-move invariant; §2.6 exports the oriented, framing-forgotten, single-component specialization | None |
| Boundary-table link to LinkDiagrams | heading "Layer 2: plane geometry, relative extension and smooth link comparison" | slug `layer-2-plane-geometry-relative-extension-and-smooth-link-comparison` = the link's anchor | Resolves | None |
| Row DifferentialGeometry/MorseTheory, "also used by LinkDiagrams' common floor" | LD §2.4 *Needs:*, LD supplier contracts | LD: Tau Ceti Morse–Sard; DG Layers 2, 5, §§3.2, 3.3, 3.5; DG §10.2 and MorseTheory absent | Overstated | C02 |
| §1.4 *Needs:* against its body | lines 548, 596–597 against 618–619 | body: LD §2.1, GT Layer 4; *Needs:* §§0.1–0.3, 1.1–1.3, PivotalSpherical Layer 10 | Omission | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | LinkDiagrams §2.5 | yes, this head, "2.5 Relative ambient extension" | yes: fixed open germs, compact support, confinement | changed |
| §1.1 | GeometricTopology Layer 1 | yes, main | yes: collars, tubular neighbourhoods | unchanged item |
| §1.2 | LinkDiagrams §2.1 | yes, "2.1 Plane realizations of PD-codes" | yes: polygonal-to-smooth comparison with controlled rounding | changed |
| §1.2 | LinkDiagrams §§2.5–2.6 | yes | yes: ambient extension; polygonal-to-smooth comparison with relative parametrization laws | changed |
| §1.2 | GeometricTopology Layers 1–2 | yes, main | yes | unchanged item |
| §1.3 | LinkDiagrams §2.4 | yes, "2.4 Relative general position" | yes: fixed-order jet interpolation, submersive evaluation, incidence manifolds, Sard, Baire | changed |
| §1.3 | LinkDiagrams §2.5 | yes | yes: relative extension | changed |
| §1.3 | DifferentialGeometry §10.2; MorseTheory M1, M3 | yes, main | yes | unchanged items |
| §1.4 (body) | LinkDiagrams §2.1; GeometricTopology Layer 4 | yes | yes: crossing-sign dictionary (computed above) | absent from *Needs:* (C01) |
| §1.4 | PivotalSpherical Layer 10 | yes, main | yes | unchanged item |
| §1.5 | LinkDiagrams §2.6 | yes, "2.6 The relative labelled Reidemeister theorem" | yes: supported plane-move word, comparison with GT presentations | changed |
| §1.5 | GeometricTopology Layer 4 | yes, main | yes | unchanged item |
| §8.2 | LinkDiagrams §2.6 | yes | yes: oriented, framing-forgotten, single-component specialization | changed |
| §8.2 | GeometricTopology Layer 4; PivotalSpherical Layers 2 and 10 | yes, main | yes | unchanged items |
| Layer 1 Dependencies | LinkDiagrams §§2.1, 2.4–2.6 | yes | yes | changed |
| Layer 8 Dependencies | LinkDiagrams §2.6 | yes | yes | changed |

- Record: the 9 layers and every heading of the README at the merge base are kept unchanged; the change alters citations only.
- Cross-roadmap citations resolved: 16 rows above, against LinkDiagrams at this head and the other suppliers on `main`.
- Direction: LinkDiagrams consumes GeometricTopology, DifferentialGeometry and ConformalMapping and names this roadmap only under its downstream consumers (§§2.1, 2.4–2.6, as cited here); it arrives on `main` with this pull request. No cycle.
- The other open pull request that changes this roadmap merges cleanly with this one; its head keeps the old "KhovanovHomology G" lines untouched, so the repointed lines survive either order.
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` exit 0, no warning; it declares nothing, so there is no signature to compare and no padding to probe.
- No file is changed outside the ten roadmap folders of the pull request.

Overlap check: read KnottedSurfaceMovies, KhovanovHomology, GeometricTopology and LinkDiagrams at this head and TanglesLongKnotsAndSatellites at its open head (the third list is empty). Shared objects: the relative general-position floor, relative ambient extension and labelled Reidemeister comparison — owner LinkDiagrams, cited here; tangle categories and Morse words — owner this roadmap. The change adds no object to this roadmap.

Source independence: changed passages only; the 27 changed lines name roadmap sections and carry no source locator or source wording, so 0 passages compared with 0 sources; largest share of the changed locators: none. Arrangement not compared: no layer is added, removed or reordered.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and Layer 8 is the Reshetikhin–Turaev functor (1990). Selinger's survey guides the rows. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The rows rest on Joyal–Street, Advances in Mathematics 88 (1991); Freyd–Yetter, J. Pure Appl. Algebra 78 (1992); Shum, J. Pure Appl. Algebra 93 (1994); and Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990). These venues are as the README's references give them and were not reopened.

## Not verifiable

- The description's statement that its own section-checking script reports no new finding: that script was not run; the section check run here shows none.
- Source locators of the sampled sections (Roseman, Golubitsky–Guillemin, Reshetikhin–Turaev): they stand in unchanged lines and no source text is recorded for this roadmap, so they were not read.

Automatic checks set aside as false positives: the listing of elaborated signatures, whose probe ends with a `#check` of a name this file, which declares nothing, does not contain; it reported an unknown identifier where there is no signature to list.

## Source issues

- none

## For the human reviewers

- none
