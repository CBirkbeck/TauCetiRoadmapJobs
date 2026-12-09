# Review of HamiltonianReduction (pull request #4352 at 22651bd)
Folder: `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `2279c5e` (the head only merges `main`), so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder holds at this head: the change is still a pure rename of "moment map" to "momentum map" in `README.md` with four kept anchors, no Lean identifier, statement, locator, layer id or supplier changes, and `Suggested.lean` is untouched. Accepted with no finding and no small correction; one format note carried from the previous review, not blocking. Whether the project adopts "momentum map" while the library's declarations keep `MomentMap` is left to the human reviewers.

## N01 — After the rename the words "moment map" occur nowhere in the prose, while the cited sources and every library name use them

Cannas da Silva (Definition 22.1), Meinrenken (§7) and Bates–Lerman say "moment map", and the Tau Ceti declarations the README names are `IsMomentMap`, `momentCocycle`, `momentDefect`. A reader who comes from those texts or searches the README for the term finds only identifiers and the four kept anchors. One clause in Conventions 1 (line 75) would connect them, for example "A momentum map (also called a moment map; Tau Ceti's `SmoothTwoForm.IsMomentMap`) satisfies …". Offered, not required.

## Previous findings

- none: the previous report (of `2279c5e`) had no finding and no small correction. Its one format note, N01, is unchanged at this head (Conventions 1, line 75: "A momentum map satisfies `d⟨μ, ξ⟩ = ι_(ξ_M) ω`") and is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Folder since `2279c5e` | `git diff 2279c5e HEAD` on the folder | 0 insertions, 0 deletions | unchanged | none |
| Whole folder change against the merge base `29845f9` (what the description describes) | word-level diff, recomputed at this head | 76 × moment→momentum, 7 × moment-map→momentum map, 2 × Moment→Momentum, 1 × (moment→(momentum, 4 anchor lines added; nothing else; `Suggested.lean` untouched | pure rename | none |
| Conventions 1, cited by the renamed text: `d⟨μ, ξ⟩ = ι_(ξ_M) ω`, and R1 Examples `μ(z) = −½\|z\|²` | circle on ℂ, `ξ_M = x∂_y − y∂_x`, `ω = dx ∧ dy` | `ι_(ξ_M) ω = dx(ξ_M) dy − dy(ξ_M) dx = −y dy − x dx = d(−½\|z\|²)`; stabilizer of 0 is S¹, of z ≠ 0 trivial | true | none |
| Description: "Every renamed heading keeps its old link anchor" | the 4 renamed headings of this folder (R1, R1.3, R2.2, R5.1); the 7 renamed headings elsewhere in the pull request | 4 of 4 here and 7 of 7 elsewhere have an `<a id="old-anchor"></a>` line before them | true | none |
| Description: Lean identifiers and file paths unchanged; "Only comments change in the Suggested.lean files" | diff of every `.lean` file in the pull request; identifiers in this README | 3 Lean files changed, 13 changed lines, all inside docstrings or comments; this folder's `Suggested.lean` has no diff; `IsMomentMap`, `momentCocycle`, `momentDefect`, `CotangentBundle.momentMap`, `…/MomentMap.lean` all still spelled so (lines 180–330, 2148–2160) | true | none |
| Description: list of roadmaps renamed; "The completed roadmaps are left alone" | file list of the pull request against `main` | 22 files: the three SymplecticGeometry roadmaps, the family's three index files, and exactly the 13 named roadmaps; no file under `Completed/`; nothing else | true | none |
| Description: "Momentum map" written without a hyphen; paper titles unchanged | search of the changed files | 0 occurrences of "momentum-map"; remaining "moment map(ping)" only in kept anchors and three cited titles (Guillemin–Sternberg, Kirwan, Lerman) | true | none |
| Description: "A few lines now run a few characters past 100 columns" | lines over 100 columns in this README, base vs head | 588 at the merge base, 604 at head: 16 more | true | none |
| Layer record: 7 layers at merge base vs head | ids R1, R1a, R2, R2a, R3, R4, R5 | all 7 present; R1's title changes one word, subject unchanged, old anchor kept | record kept | none |

The rows of the previous review for untouched statements stand as in the previous review, of `2279c5e`.

- Source locators checked against the text: 0 new (no passage changed since `2279c5e`; the two of the previous review stand).
- Sampled targets ("This roadmap owns", "Already in the library", "Owned elsewhere and consumed here", "Not claimed"): none falls in a changed passage, there being none.
- Library declarations: every `MomentMap` identifier and path the README names is spelled as at the previous head; none was re-opened beyond that.
- Cross-roadmap citations: no file in the tree links to the four old heading anchors or quotes the four old heading titles; the family index's lines on this roadmap say "momentum map" consistently.
- Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings only (lines 56 and 74). One-tactic probe not rerun: the file is unchanged against the merge base.
- Pull request text: title and description agree with this folder's change (a revision of a roadmap on main; rename only; four headings renamed with anchors kept; no section, headline theorem, declaration or supplier removed or added). The description states the order against the open pull requests that edit the same lines (they go first); the two that conflict at this head do so in GeometricQuantization and GaugeQuiltFieldTheory, not in this folder.
- Changes outside the pull request's own folders: none (the diff against `main`, excluding its roadmap folders and the family index, is empty).
- Overlap check: read ConvexityToric, SymplecticGeometry (family index), GeometricQuantization; nothing shared (the change moves no ownership; no id this README cites is dropped by an open pull request, and this pull request drops no id).
- Downstream use: not re-run (incremental re-review; no statement altered).

Source independence: changed passages only; 0 passages compared, no passage having changed since `2279c5e` (the previous review compared 2 passages with 2 sources, CannasDaSilva2001 and Meinrenken2024, none shared); largest share Meinrenken2024, 11 of 52 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Marsden–Weinstein–Meyer reduction, the Marle–Guillemin–Sternberg normal form, Banyaga's flux sequence (1978), Bott's Morse theory of orbits (1956), Bates–Lerman singular reduction (1997) and Huebschmann's local models of flat-connection moduli (1995–96) over Atiyah–Bott's surface gauge theory; rests on the README's sources and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for HTML anchor tags flagged the four `<a id="…"></a>` lines, each of which stands directly before a heading whose words this change alters and keeps that heading's old link anchor, as a renamed heading is asked to do; a hand-run of the checks also reports the pull request's other roadmap folders as changes outside this folder, though they are the pull request's own and the diff outside them is empty.

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" throughout while the Tau Ceti declarations stay `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; the README's cited sources (Cannas da Silva, Meinrenken, Bates–Lerman) say "moment map", Ortega–Ratiu "momentum map". Which term the project uses is yours to decide.
