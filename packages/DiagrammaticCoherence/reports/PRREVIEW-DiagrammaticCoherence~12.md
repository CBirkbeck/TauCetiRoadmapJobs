# Review of DiagrammaticCoherence (pull request #7229 at 84327cd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `16a3d48`, and of the pull request's title and description against this head. Accepted: there is no finding. Both small corrections of the previous review are repaired as proposed (the *Needs:* line of §1.4 now names LinkDiagrams §2.1 and GeometricTopology Layer 4; the DifferentialGeometry/MorseTheory row now claims only the flows for LinkDiagrams), and the crossing sign was recomputed against both suppliers (determinant 2π > 0, positive on all three sides). One small correction about the description and one format note carried over, neither blocking; nothing is left for a human to decide.

## C01 — The description says of this roadmap only that its citations are repointed; the head also adds two items to the *Needs:* line of §1.4

A reader of the description expects that the DiagrammaticCoherence change is a renaming of citations. Its only sentence on the folder is "The citations of the moved units are repointed to LinkDiagrams in KnottedSurfaceMovies, DiagrammaticCoherence, Foams, …". At this head the *Needs:* line of §1.4 (lines 618–621) also gains "LinkDiagrams §2.1 and GeometricTopology Layer 4 for the crossing-sign comparison and the plane-picture dictionary", which changes what §1.4 is scheduled behind; GeometricTopology Layer 4 was on no *Needs:* line of §1.4 on `main`. The description records the same kind of change for KhovanovHomology ("The needs lines of §§2.4 and 4.4 add LinkDiagrams §§1.2 and 1.8, which their text uses").

A sentence that would make it complete: "In DiagrammaticCoherence the needs line of §1.4 also adds LinkDiagrams §2.1 and GeometricTopology Layer 4, which its text uses." No supplier of the roadmap is added or dropped by this: both were already in the Layer 1 Dependencies. The title and the rest of the description agree with this folder at this head.

## N01 — The paragraph "From TauCetiRoadmap.LinkDiagrams" writes the supplier's sections without its name, and this roadmap has a §2.1 of its own

Lines 1402–1406 write "§2.4", "§2.5" and "§§2.1 and 2.6"; this README's own §2.1 is the planar comparison. "LinkDiagrams §2.4", "LinkDiagrams §2.5" and "LinkDiagrams §§2.1 and 2.6" would exclude the other reading.

<details><summary>What was checked</summary>

- The 6 changed lines: the *Needs:* line of §1.4 and the DifferentialGeometry/MorseTheory row of the boundary table. No heading, statement, source locator or Lean line changed; `Suggested.lean` is unchanged and declares nothing.
- Of the seeded sample no section is touched by the change (§1.4 is not in it); the sampled locators stand in unchanged lines and were not reopened.
- Automatic checks: all passed. The check that every supplier of this roadmap is earlier in the merge order, so that no roadmap waits on a later one, read 55 roadmaps and 191 edges and reported 0 problems (no UPWARD or CYCLE line). Section check: `sections: 0 finding(s)` against the merge base. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean`: exit 0, no message.
- No file is changed outside the ten roadmap folders of the pull request and its fingerprint-change record.
- Fingerprint record: all 25 units of this folder are classified editorial and are read so. §1.4 was read on `main` and at this head: its statement, hypotheses and Checks are unchanged; the citation is repointed and the *Needs:* line names two suppliers its text already used. Editorial is right.
- Title and description read against this head: see C01. The statements that this roadmap no longer names KhovanovHomology (0 occurrences in the README), that KhovanovHomology no longer lists it as a consumer, and that LinkDiagrams consumes only GeometricTopology, DifferentialGeometry and ConformalMapping (its three supplier-contract headings) hold.

</details>

## Previous findings

The previous review had no finding; its small corrections and format note:

- C01 — repaired: "*Needs:* §§0.1–0.3 and 1.1–1.3; PivotalSpherical Layer 10 …; LinkDiagrams §2.1 and GeometricTopology Layer 4 for the crossing-sign comparison and the plane-picture dictionary."
- C02 — repaired: "Supply flows, Sard, Morse normal forms and approximation at their actual hypotheses, of which LinkDiagrams' common floor also uses the flows (DifferentialGeometry §§3.2, 3.3, 3.5)."
- N01 — not repaired: "The common relative finite-dimensional jet/multijet floor of §2.4 … of §2.5 … of §§2.1 and 2.6" (written again above as N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 positive crossing against LinkDiagrams §2.1 (now on the *Needs:* line) | paths `(−cos πt,t,sin πt)`, `(cos πt,t,−sin πt)` at t=½ | DC: velocities (π,1,0) at z=1 (over), (−π,1,0) at z=−1; det=π·1−1·(−π)=2π>0. LD: positive iff det(over,under)>0; its Check det((1,0),(0,1))=1 | Agree, +1 | None |
| §1.4 depth reversal against LinkDiagrams §2.1 | z ↦ −z | DC: over/under swap, det((−π,1),(π,1))=−π−π=−2π, exponent −1, writhe −1. LD Check: exchanging heights gives negative | Agree | None |
| §1.4 against GeometricTopology's convention for Layer 4 (now on the *Needs:* line) | braid letter `(i,+1)` | GT: right-handed crossing counts +1; strand entering on position i is over at a positive crossing. DC: left input over, exponent +1, writhe +1 | Agree | None |
| Row DifferentialGeometry/MorseTheory, "LinkDiagrams' common floor also uses the flows (§§3.2, 3.3, 3.5)" | LD §2.4 and §2.5 *Needs:*, LD supplier contracts | LD §2.4: Tau Ceti Morse–Sard, DG Layer 3; §2.5: DG §§3.2, 3.3, 3.5; DG §10.2 and MorseTheory absent (0 occurrences) | True as now written | None |

The rows for untouched statements stand as in the previous review, of `16a3d48`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | LinkDiagrams §2.1 | yes, this head, "2.1 Plane realizations of PD-codes" | yes: projection `(x,y,z) ↦ (x,y)`, larger z over, sign by the determinant of over and under directions | added to *Needs:* |
| §1.4 | GeometricTopology Layer 4 | yes, this head, "Layer 4: knots and links"; §4.2 diagrams and presentations | yes: diagram presentations, braid closures with the over-strand rule for a positive letter | added to *Needs:* |
| §1.4 | PivotalSpherical Layer 10 | yes, "Layer 10: balanced, ribbon and the centre" | yes: twist from braiding and pivotal structure | unchanged item |

- Source locators checked against the text: 0 (the changed lines carry none).
- Library declarations opened: 0 (the changed lines name none; `Suggested.lean` declares nothing).
- Cross-roadmap citations resolved: 3 rows above, plus the row of the boundary table against LinkDiagrams §§2.4–2.5 and its supplier contracts.
- Record: 9 layers and every heading of the README at the merge base are kept; 0 headings removed or added.
- Automatic checks: all passed; dependency check 0 problems; section check 0 findings; elaboration exit 0 with no warning.
- The other open pull request that changes this roadmap merges cleanly with this one.

Overlap check: read KnottedSurfaceMovies, KhovanovHomology, GeometricTopology and LinkDiagrams at this head (the third list is empty). Shared objects: the relative general-position floor, relative ambient extension, plane realizations with their crossing-sign rule, and the labelled Reidemeister comparison — owner LinkDiagrams, cited here; knot presentations and braid closures — owner GeometricTopology, cited here; tangle categories and Morse words — owner this roadmap. The change adds no object to this roadmap.

Source independence: changed passages only; the 6 changed lines name roadmap sections and carry no source locator or source wording, so 0 passages compared with 0 sources; largest share of the changed locators: none. Arrangement not compared: no layer is added, removed or reordered.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and Layer 8 is the Reshetikhin–Turaev functor (1990). Selinger's survey guides the rows. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The rows rest on Joyal–Street, Advances in Mathematics 88 (1991); Freyd–Yetter, J. Pure Appl. Algebra 78 (1992); Shum, J. Pure Appl. Algebra 93 (1994); and Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990). These venues are as the README's references give them and were not reopened.

## Not verifiable

- The description's statement that its own section-checking script reports no new finding: that script was not run; the section check run here shows none.
- Source locators of the sampled sections: they stand in unchanged lines and no source text is recorded for this roadmap, so they were not read.
- The description's sentences about the other nine folders of the pull request were read only where they bear on this roadmap; each folder has its own review.

Automatic checks set aside as false positives: the listing of elaborated signatures, whose probe ends with a `#check` of a name this file, which declares nothing, does not contain; it reported an unknown identifier where there is no signature to list.

## Source issues

- none

## For the human reviewers

- none
