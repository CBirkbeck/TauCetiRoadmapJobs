# Review of DiagrammaticCoherence (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: this folder is unchanged since the previous review, and the pull request's title and description, read against this head, say nothing about DiagrammaticCoherence that the head contradicts and leave no change of this folder unstated. There are no findings and no small corrections; two format notes, neither blocking. Nothing is left for a human to decide beyond final approval.

## N01 — The LinkDiagrams supplier paragraph abbreviates its section citations

In `TauCetiRoadmap/DiagrammaticCoherence/README.md`, lines 1402–1406, "the jet/multijet floor of §2.4", "the ambient-extension target of §2.5" and "the finite-labelled smooth link comparison of §§2.1 and 2.6" are LinkDiagrams sections, while this README has a §2.1 of its own (the planar comparison). Writing "LinkDiagrams §2.4", "LinkDiagrams §2.5" and "LinkDiagrams §§2.1 and 2.6" would rule out the other reading.

## N02 — "MorseTheory M1, M3" names two layers without a sign

The needs line of §1.3 (line 539) and the Dependencies of Layer 1 (line 714) write "MorseTheory M1, M3" and "MorseTheory M1 and M3". MorseTheory's headings are "Layer 1: … (M1)" and "Layer 3: … (M3)", so "MorseTheory Layers 1 and 3" would cite them by the ids the headings carry and be read as a supplier citation by the tools. The wording is as on main; this pull request did not introduce it.

## Previous findings

The previous report had no finding and no small correction.

- N01 — not repaired: "jet/multijet floor of §2.4 … ambient-extension target of §2.5 … smooth link comparison of §§2.1 and 2.6" stands at lines 1402–1406; carried above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5 Morse words, Checks on exchanging heights (the section whose closed specialization the changed text compares with LinkDiagrams §2.6) | Coupons labelled 2 and 3; braid generators σ₁=(12), σ₂=(23) on three strands | Coupons: 2·3 = 6 = 3·2. Braids: (12)(23) sends 1→2→3→1, i.e. (123); (23)(12) sends 1→3→2→1, i.e. (132); (123) ≠ (132). | Both Checks true; the second separates the exchange rule from a rule that commutes all features | None |

The rows for untouched statements stand as in the previous review, of `d83eb19`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | LinkDiagrams §2.6 | yes, "2.6 The relative labelled Reidemeister theorem" at this head | yes: it exports a supported plane-move word with transports and the comparison with GeometricTopology's presentations | no section changed since `d83eb19`; reopened because the description rests on it |

- Folder diff since `d83eb19`: 0 lines. Against the merge base: 30 insertions, 28 deletions in the README, no heading and no Lean declaration added or removed, all 9 layers kept; every changed line replaces a KhovanovHomology G citation by a LinkDiagrams section, or adds LinkDiagrams §2.1 and GeometricTopology Layer 4 to the needs of §1.4.
- Title and description against that diff and this head: the repointing of the moved units to LinkDiagrams, the added needs of §1.4, and "DiagrammaticCoherence is no longer listed" among KhovanovHomology's consumers (no mention of this roadmap remains in the KhovanovHomology README at this head) all hold; LinkDiagrams' consumer list names this roadmap for §§2.1 and 2.4–2.6, the sections this README cites. No KhovanovHomology citation remains in this README.
- Cross-roadmap citations resolved at this head: LinkDiagrams §§2.1, 2.4, 2.5, 2.6 (headings present under its Layer 2, whose anchor the supplier table links); MorseTheory Layers 1 and 3 (headings carrying M1 and M3). Source locators reopened: 0. Library declarations reopened: 0; `Suggested.lean` has no declaration, so there is nothing to probe.
- Automatic checks at this head: all passed. Direct elaboration of `Suggested.lean` exited 0 with no diagnostic.
- Dependency output: `depcheck: 85 roadmaps, 341 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder since `d83eb19`: Foams (README and `Suggested.lean`), one consumer line of LinkDiagrams about EquivariantGlNLinkHomology, and the fingerprint record's digest and note for another roadmap; all in folders the pull request owns. The record's DiagrammaticCoherence entry is unchanged: 25 units, all read as editorial, and each change is a citation retargeted to the section that now states the same material (§1.4 gains two needs its text already used).
- Filed text: none found.

Overlap check: read KnottedSurfaceMovies, KhovanovHomology, GeometricTopology and LinkDiagrams at this head where they name this roadmap; ownership is as the previous review found it: LinkDiagrams owns the shared jet/extension floor and the closed-link comparison, GeometricTopology owns knot presentations, DiagrammaticCoherence owns coupon tangles and Morse words. #6630 also changes this folder and merges cleanly with this head; no cited id is dropped.

Source independence: changed passages only; 0 changed passages and 0 new source locators since `d83eb19`, so 0 passages compared with 0 sources. Arrangement not compared again: no layer added, removed or reordered.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and Layer 8 is the Reshetikhin–Turaev functor (1990). Selinger's survey guides the rows. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The rows rest on Joyal–Street, Advances in Mathematics 88 (1991); Freyd–Yetter, J. Pure Appl. Algebra 78 (1992); Shum, J. Pure Appl. Algebra 93 (1994); and Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990). These venues are as the README's references give them and were not reopened.

## Filed text

Filed text: none found.

## Not verifiable

- Unchanged source locators, including the seeded sample, were not reopened in this zero-line re-review.
- The description's sentences about the other nine roadmap folders were checked only where they bear on DiagrammaticCoherence; those folders have reviews of their own.
- The description's `check_sections.py --base origin/main` was not run directly; the section check run here returned zero findings.

## Source issues

- none

## For the human reviewers

- none
