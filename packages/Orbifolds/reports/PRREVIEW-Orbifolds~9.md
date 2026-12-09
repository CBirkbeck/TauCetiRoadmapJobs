# Review of Orbifolds (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review: the folder `TauCetiRoadmap/Orbifolds/` is unchanged since `2279c5e` (0 lines; the new head only merges main), and this round read the pull request's title and description against the head. They describe the change to this roadmap truly: two words in one ownership paragraph of the README, "moment" → "momentum map", no heading, layer or Lean declaration touched. There is no finding, no small correction and no format note. One point is left for a human: prose says "momentum map" while the Lean names keep `IsMomentMap`.

## Previous findings

- The previous report (of `2279c5e`) had no finding, no small correction and no format note; nothing to repair, and the folder is byte-identical at this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Ownership sentence citing HamiltonianReduction R3: "its momentum map, kernel and descent application" (README line 1776; the only text the pull request changes here) | §R3.0 read at this head; `S¹` on `ℂ`, `ω = dx∧dy`, `ξ_M = (−y, x)` | `ω(ξ_M, v) = −x v_x − y v_y = dμ(v)` for `μ = −\|z\|²/2`; at `0`: `dμ = 0`, `𝔤_x = ℝ`, annihilator `0`; at `z ≠ 0`: `𝔤_x = 0`, `dμ` onto | §R3.0 states the differential identity `⟨dμ_x(v), ξ⟩ = ω(ξ_M(x), v)`, the kernel formula and the generic form descent; the sentence names them truly | none |
| Description: "Only comments change in the Suggested.lean files"; Lean identifiers unchanged | diff of this folder and of every `Suggested.lean` against the merge base | this folder: 2 insertions, 2 deletions, README only, lines 1776 and 1782; `Suggested.lean` files of the pull request: 12 changed lines, all in docstrings or comments | true | none |
| Headline `isTriangulable_orbitRel_quotient` (§3.1; untouched) | elaboration at this head | one warning, `declaration uses sorry`, at line 45; elaborated type keeps all binders (compact Lie group `K`, Hausdorff second-countable `M`, smooth action) | elaborates | none |

The rows for the untouched statements stand as in the previous review, of `2279c5e`.

- Source locators checked against the text: 0; the folder did not change, so no target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: 0 new; no Lean statement or library name changed.
- Cross-roadmap citations resolved at this head: 1 (HamiltonianReduction §R3.0: momentum map differential identity, level pieces with the kernel formula, generic form descent).
- Record: against the merge base the folder differs in two words of one paragraph; 7 layers, no heading, item or Lean declaration removed, added or restated.
- Automatic checks: every check passed at this head. Dependency check output: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`. The pull request changes nothing outside the roadmap folders it lists and the SymplecticGeometry family index.
- Elaboration of `Suggested.lean`: `sorry` the only warning (one theorem, line 45).
- Pull request text, read against this head: the title names the rename; the description lists Orbifolds among the roadmaps revised; "a bare 'moment' that stands for the momentum map" covers line 1776; "The completed roadmaps are left alone" holds (no file under `Completed/` differs from the merge base); "A few lines now run a few characters past 100 columns" holds (line 1776 is 104); "Every renamed heading keeps its old link anchor" does not bear on this folder (no heading changed); the order against the conflicting open pull requests is stated (they go first, the rename is reapplied). No sentence is contradicted and no change to this roadmap is left unstated.
- Overlap check: read StringOrientation, ImplicitAtlases, HamiltonianReduction; nothing shared (HamiltonianReduction owns its level restriction and descent and cites this roadmap, as before). The open pull requests that conflict with this one conflict in GeometricQuantization and GaugeQuiltFieldTheory, not in this folder.

Source independence: 1 passage compared with 0 sources (changed passages only: the pull request's one changed sentence here is ownership bookkeeping citing no source), none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap builds proper étale groupoid presentations of orbifolds, their rational and de Rham comparisons and Yang's triangulation theorem (Yang 1963, proved by Verona 1980), following Moerdijk 2002 and Moerdijk–Pronk 1997/1999; these feed Hamiltonian reduction at locally free levels and Duistermaat–Heckman applications. Rests on the README and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Terminology: the README now says "momentum map" while the pinned Tau Ceti declarations keep `IsMomentMap` and similar names (description, "Unchanged"). Whether prose and Lean names may differ until a library rename is a project decision.
