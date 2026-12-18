# Review of DiagrammaticCoherence (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `992c940`. Accepted. Every citation of the old "KhovanovHomology G" is repointed to the section of LinkDiagrams (added by the same pull request) that now states it. Each was checked against LinkDiagrams §§2.1 and 2.4–2.6, including the crossing-sign convention, which agrees with §1.4's crossing (determinant 2π > 0 on both sides). No layer or item is removed and the dependency check is clean. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — §1.4 compares its crossing with LinkDiagrams §2.1 and GeometricTopology Layer 4 and builds a dictionary to their plane pictures, but its *Needs:* line names neither

An implementer of §1.4 who reads only its *Needs:* line would not know that the crossing dictionary depends on the plane realizations of LinkDiagrams §2.1 and on GeometricTopology's presentations. The body says "Compare its right-handed sign with LinkDiagrams §2.1 and GT's crossing conventions" (line 548). It also builds "the dictionary to native positive Artin generators and LinkDiagrams §2.1/GeometricTopology Layer 4 supported plane pictures" (lines 596–597). The *Needs:* line (lines 618–619) lists only §§0.1–0.3, 1.1–1.3 and PivotalSpherical Layer 10.

The Layer 1 Dependencies (line 713) do name LinkDiagrams §2.1, so the supplier edge exists at the level of the layer. On `main` the same gap existed with "Khovanov G". The fix is to append "LinkDiagrams §2.1 and GeometricTopology Layer 4 for the crossing-sign comparison and the plane-picture dictionary" to the *Needs:* line.

## C02 — The DifferentialGeometry/MorseTheory row says that LinkDiagrams' common floor also uses Sard and the Morse normal forms, but LinkDiagrams takes only the flows from these suppliers

The changed row (line 1337) says that DifferentialGeometry Layers 3 and 10.2 and MorseTheory M1 and M3 "Supply flows, Sard, Morse normal forms and approximation …, also used by LinkDiagrams' common floor". LinkDiagrams §2.4 takes Sard from Tau Ceti's `TauCeti.interior_image_criticalPoints_eq_empty`. Neither its *Needs:* lines nor its supplier contracts name DifferentialGeometry §10.2 or MorseTheory. From DifferentialGeometry it uses only Layers 2 and 5 and §§3.2, 3.3 and 3.5. Suggested wording: "…, of which LinkDiagrams' common floor also uses the flows (DifferentialGeometry §§3.2, 3.3, 3.5)".

## N01 — The paragraph "From TauCetiRoadmap.LinkDiagrams" writes the supplier's sections without its name, and this roadmap has its own §2.1

Lines 1400–1405 write "§2.4", "§2.5" and "§§2.1 and 2.6". This README's own §2.1 is the planar comparison. Writing "LinkDiagrams §2.4", "LinkDiagrams §2.5" and "LinkDiagrams §§2.1 and 2.6" would rule out that reading, for readers and for the tools.

<details><summary>What was checked</summary>

- Previous findings: the previous report on this roadmap was of the other open pull request that changes it, and it had no finding. Its small corrections and format notes concern Layer 9 and §0.4 of that pull request, neither of which is in this head.
- The 27 changed lines are citation rewrites in the overview, §§1.1–1.5, the Layer 1 Dependencies, §8.2, the Layer 8 Dependencies, the consumers' order paragraph, the boundary table and the supplier contracts. Each was checked against LinkDiagrams at this head. No *Needs:* line, Dependencies paragraph or text of this roadmap mentions KhovanovHomology any more.
- Of the seeded sample, the changes touch §§1.1, 1.3, 1.4, 1.5 and 8.2, and only their supplier citations. Their source locators lie in unchanged lines.
- Automatic checks: all passed. The check that every supplier comes earlier in the merge order and that no cycle arises read 45 roadmaps and 155 supplier edges and found no problem. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean` (unchanged, no declarations): exit 0, no message.
- The pull request's text agrees with this folder's change: the citations are repointed and the roadmap consumes LinkDiagrams instead of KhovanovHomology.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 positive crossing against LinkDiagrams §2.1's sign rule | paths `(−cos πt,t,sin πt)`, `(cos πt,t,−sin πt)` at t=½ | DC: over z=1, v_over=(π,1), v_under=(−π,1), det 2π>0 → +1. LD: det(over,under)>0 positive; its Check det((1,0),(0,1))=1 | Agree | None |
| §1.4 depth reversal against LinkDiagrams §2.1 | z ↦ −z | DC: exponent −1, writhe −1. LD: exchanging heights flips sign; det((−π,1),(π,1))=−2π | Agree | None |
| §1.4 crossing against Tau Ceti braid closure and LD §2.7 | positive letter, upward strands | left input over, SW→NE over and SE→NW under: det((1,1),(−1,1))=2>0, sign +1, as `crossingSign_closure` | Agree | None |
| §1.3 dimension count, consumed from LinkDiagrams §2.4 | one-parameter edges, s=2 and 3 | dim P+s·d = 1+2=3, tangency codim 2+1=3 → isolated; 1+3=4, triple codim 4 → isolated | Agree with §2.4's same-parameter multijet domain | None |
| §§1.1–1.2 use of LinkDiagrams §2.5 hypotheses | constant family; empty family; suspended field (1,V) | velocity 0 → identity diffeotopy; empty → identity; time coordinate rises at rate 1 and reaches 1 inside the compact support | §2.5 states the fixed germs, compact support and confinement that DC retains | None |
| §1.2 "LinkDiagrams §§2.1 and 2.6 supply the closed-link polygonal–smooth comparison" | circle; interval with one coupon | circle: 0 boundary points, inside §2.6's closed links; interval+coupon: 2 endpoints and a 2-cell, outside it | Agree: "neither alone supplies" the relative statement | None |
| §8.2 ordinary-knot normalization through LinkDiagrams §2.6 | unknot; q=2, d=3, RT 6 at w=1; R1± | unknot N=d⁻¹·d=1; (1/3)(1/2)6=1; w=2: (1/3)(1/4)12=1; w=0: (1/3)·3=1 | R1-invariant; §2.6's framing-forgotten knot specialization gives the rest | None |
| Boundary-table link | heading of LinkDiagrams Layer 2 | slug `layer-2-plane-geometry-relative-extension-and-smooth-link-comparison` = link anchor; on `main` the old `#g-…` anchor matched no heading (KhovanovHomology had Layer 8) | Resolves | None |
| Row DifferentialGeometry/MorseTheory, "also used by LinkDiagrams" | LinkDiagrams §2.4 *Needs:*, supplier contracts | LD: Tau Ceti Morse–Sard, DG Layers 2, 5 and §§3.2, 3.3, 3.5; DG §10.2 and MorseTheory: absent | Overstated | C02 |
| §1.4 *Needs:* against its body | lines 548, 597 against 618–619 | body: LinkDiagrams §2.1 and GT Layer 4; *Needs:* §§0.1–0.3, 1.1–1.3, PivotalSpherical Layer 10 | Omission | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | LinkDiagrams §2.5 | yes, this head, "2.5 Relative ambient extension" | yes: fixed open germs, one compact support, finite-time confinement | changed |
| §1.1 | GeometricTopology Layer 1 | yes, main | yes: collars, tubular neighbourhoods | unchanged item |
| §1.2 | LinkDiagrams §2.1 | yes | yes: controlled polygonal-to-smooth rounding | changed |
| §1.2 | LinkDiagrams §§2.5–2.6 | yes | yes: extension; polygonal-to-smooth comparison with relative parametrization laws | changed |
| §1.2 | GeometricTopology Layers 1–2 | yes, main | yes: collars, locally flat embeddings | unchanged item |
| §1.3 | LinkDiagrams §2.4 | yes, "2.4 Relative general position" | yes: fixed-order jets, submersive evaluation, incidence, Sard, Baire | changed |
| §1.3 | LinkDiagrams §2.5 | yes | yes: relative extension | changed |
| §1.3 | DifferentialGeometry §10.2 | yes, main, "10.2 Sard" | yes | unchanged item |
| §1.3 | MorseTheory M1, M3 | yes, main, Layers 1 and 3 | yes: normal forms, approximation | unchanged item |
| §1.4 (body) | LinkDiagrams §2.1; GeometricTopology Layer 4 | yes | yes: crossing-sign dictionary, computed above | not on *Needs:* (C01) |
| §1.4 | PivotalSpherical Layer 10 | yes, main, "Layer 10: balanced, ribbon and the centre" | yes: its contract `TauCeti.balancedOfBraidedPivotal`, twist `φ_X ≫ u_X⁻¹` with `u` the Drinfeld curl; 10.1 the ribbon converse | unchanged *Needs:* item |
| §1.5 | LinkDiagrams §2.6 | yes, "2.6 The relative labelled Reidemeister theorem" | yes: supported plane-move words, comparison with GT presentations | changed |
| §1.5 | GeometricTopology Layer 4 | yes, main, §4.2 | yes | unchanged item |
| §8.2 | LinkDiagrams §2.6 | yes | yes: oriented single-component, framing-forgotten specialization | changed |
| §8.2 | GeometricTopology Layer 4; PivotalSpherical Layers 2 and 10 | yes, main | yes: knot presentations; traces; balanced and ribbon structures | unchanged items |
| Layer 1 Dependencies | LinkDiagrams §§2.1, 2.4–2.6 | yes | yes | changed |
| Layer 8 Dependencies | LinkDiagrams §2.6 | yes | yes | changed |

- Record: 9 layers and every numbered section at the merge base are kept with their titles and statements. The change alters only citations (0 headings removed or added).
- Cross-roadmap citations resolved: 17 rows above, against LinkDiagrams at this head and GeometricTopology, DifferentialGeometry, MorseTheory and PivotalSpherical as of `main`. A word comparison shows that LinkDiagrams §§2.1–2.8 are KhovanovHomology §§8.1–8.8 of `main` with only their section references and a few words changed, so each repointed citation keeps its content.
- Direction: LinkDiagrams, added by this pull request, consumes GeometricTopology, DifferentialGeometry and ConformalMapping and names this roadmap only among its consumers (§§2.1, 2.4–2.6, as cited here). No cycle.
- Other open pull requests that change this roadmap (a metadata change, and the one adding Layer 9) merge cleanly with this one. The second keeps the old "KhovanovHomology G" lines unchanged, so the repointed lines survive either order.
- Dependency check output: 45 roadmaps, 155 edges, 0 problems; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exit 0, no warning; it declares nothing, so there is no signature to compare and no padding to probe.
- No file changed outside the ten roadmap folders of the pull request.

Overlap check: read KnottedSurfaceMovies (main, this head and its open revision), TuraevViroCentreComparison, TanglesLongKnotsAndSatellites, AnnularKhovanovHomology, GeometricTopology and KhovanovHomology; the third list is empty. Shared objects:
- the relative general-position floor, the relative ambient extension and the labelled Reidemeister comparison: owner LinkDiagrams in this pull request, cited here. The open KnottedSurfaceMovies revision consumes the same objects from the old KhovanovHomology numbering and claims none;
- tangle categories and Morse words of tangles: owner this roadmap, as TanglesLongKnotsAndSatellites and AnnularKhovanovHomology say;
- the change adds no object to this roadmap.

Source independence: changed passages only; the 27 changed lines name roadmap sections and carry no source locator or source wording, so 0 passages compared, with 0 sources; largest share of the changed locators: none. Arrangement not compared, as no layer is added, removed or reordered.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and Layer 8 is the Reshetikhin–Turaev functor (1990). Selinger's survey guides the rows. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The rows rest on Joyal–Street, Advances in Mathematics 88 (1991); Freyd–Yetter, J. Pure Appl. Algebra 78 (1992); Shum, J. Pure Appl. Algebra 93 (1994); and Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990). These venues are as the README's references give them and were not reopened.

## Not verifiable

- The description's statement that its own section checker reports no cycle: that script was not run here; the dependency check above shows none.

Automatic checks set aside as false positives: the listing of elaborated signatures. Its probe ends with a `#check` of a name that this file, which declares nothing, does not contain, so it reported an unknown identifier where there is no signature to list.

## Source issues

- none

## For the human reviewers

- none
