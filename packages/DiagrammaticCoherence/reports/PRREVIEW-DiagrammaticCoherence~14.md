# Review of DiagrammaticCoherence (pull request #7229 at d83eb19)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking issue. The description now records the §1.4 dependency change requested in the previous review and agrees with this folder's change against the base. There are no small corrections and one carried-over format note; nothing requires a separate human decision beyond final approval.

## N01 — The LinkDiagrams supplier paragraph abbreviates its section citations

In `TauCetiRoadmap/DiagrammaticCoherence/README.md`, lines 1402–1406, writing “LinkDiagrams §2.4”, “LinkDiagrams §2.5” and “LinkDiagrams §§2.1 and 2.6” would distinguish these references from this roadmap's own numbering.

## Previous findings

The previous report had no blocking findings.

- C01 — repaired: “In DiagrammaticCoherence the needs line of §1.4 also adds LinkDiagrams §2.1 and GeometricTopology Layer 4, which its text uses.”
- N01 — not repaired: “jet/multijet floor of §2.4”, “ambient-extension target of §2.5” and “smooth link comparison of §§2.1 and 2.6” remain; carried above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 crossing-sign comparison, cited in the updated description | t=½ in the two specified paths; then reverse depth | Original: heights ±1, tangents (π,1),(−π,1), determinant 2π, sign +1. Reversed: determinant −2π, sign −1. LinkDiagrams assigns those same signs. | Both agree; GeometricTopology assigns +1 to the left-input overcrossing | None |

The rows for untouched statements stand as in the previous review, of `84327cd`.

- Folder diff since `84327cd`: 0 lines; against the merge base: 30 insertions, 28 deletions, 0 headings or Lean declarations added or removed; all 9 layers retained.
- Title and description checked against that full folder diff: supplier replacement, §1.4 needs, and unchanged targets are represented; the previous description correction is repaired.
- Source locators reopened: 0; no source, target or section changed. Library declarations reopened: 0; Suggested.lean has 0 declarations, so signature and one-tactic probes have no targets.
- Crossing conventions reopened: LinkDiagrams §2.1, lines 405–435; GeometricTopology conventions, lines 172–182; DiagrammaticCoherence §1.4, lines 542–621.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Independently rerun targeted build succeeded; direct Lean elaboration exited 0 without diagnostics.
- Dependency output: `depcheck: 66 roadmaps, 237 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Outside-folder diff: only the declared PR folders and fingerprint record; since the previous review, DifferentialGeometry's consumer-list edit leaves its DiagrammaticCoherence entry unchanged. This folder's 25 editorial classifications are unchanged and read as editorial.
- Filed text: none found.

Overlap check: the previous audit read KnottedSurfaceMovies, KhovanovHomology, GeometricTopology and LinkDiagrams. Its ownership conclusions stand: LinkDiagrams owns the shared jet/extension and closed-link comparison inputs; GeometricTopology owns knot presentations; DiagrammaticCoherence owns coupon tangles and Morse words. No object changed in this re-review. The current overlap report lists #6630 as merging cleanly and no dropped cited ids.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source locators, so 0 passages compared with 0 sources. Largest share of changed locators: none. Arrangement not compared again: no layer was added, removed or reordered.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and Layer 8 is the Reshetikhin–Turaev functor (1990). Selinger's survey guides the rows. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The rows rest on Joyal–Street, Advances in Mathematics 88 (1991); Freyd–Yetter, J. Pure Appl. Algebra 78 (1992); Shum, J. Pure Appl. Algebra 93 (1994); and Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990). These venues are as the README's references give them and were not reopened.

## Not verifiable

- Unchanged source locators, including the seeded sample, were not reopened in this zero-line re-review.
- Claims about the other nine roadmap folders were checked only where they bear on DiagrammaticCoherence; those folders have separate reviews.
- The description's named section-checking script was not run directly; the required section check independently returned zero findings.

## Source issues

- none

## For the human reviewers

- none
