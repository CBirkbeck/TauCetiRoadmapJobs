# Review of Orbifolds (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 2 lines changed since `cdf5b6b`. The one changed sentence in the ownership paragraph of `TauCetiRoadmap/Orbifolds/README.md` now reads "its momentum map, kernel and descent application", which is the wording the previous review's only remark (a format note) offered and which matches HamiltonianReduction §R3.0 at this head. There is no finding, no small correction and no format note. One point is left for a human: prose says "momentum map" while the Lean names keep `IsMomentMap`.

## Previous findings

- The previous report (of `cdf5b6b`) had no finding and no small correction.
- N01 (format note) — repaired: "its restricted symplectic form, its momentum map, kernel and descent application" (README line 1776); the three items are those §R3.0 of HamiltonianReduction names.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: HamiltonianReduction R3 owns its momentum map, kernel and descent application (README line 1776) | §R3.0 read at this head; `S¹` on `ℂ`, `ω = dx∧dy`, `μ = −\|z\|²/2` | `ω(ξ_M, v) = −x v_x − y v_y = dμ(v)`; at `0`: `dμ = 0`, `𝔤_x = ℝ`, annihilator `0`; at `z ≠ 0`: `𝔤_x = 0`, `dμ` onto | §R3.0 states the momentum map differential identity, the kernel formula and the form descent; the sentence describes them truly | none |
| Same paragraph: "no second momentum map, symplectic reduction or toric classification is constructed here (§7.3)" | search of the folder for "moment" | two occurrences, both in this paragraph (lines 1776, 1782); none in `Suggested.lean` | true | none |
| Headline `isTriangulable_orbitRel_quotient` (§3.1; untouched) | elaboration at this head | one warning, `declaration uses sorry`, at line 45; no declaration changed | elaborates | none |

The rows for the untouched statements stand as in the previous review, of `cdf5b6b`.

- Source locators checked against the text: 0; the changed sentence cites no source, and no target of the seeded sample lies in or depends on it.
- Library declarations opened at the pin: 0 new; the diff touches no Lean statement and no library name.
- Cross-roadmap citations resolved at this head: 1 (HamiltonianReduction §R3.0: momentum map differential identity, level pieces with the kernel formula, generic form descent).
- Record: the folder differs from the merge base in two words of one paragraph; 7 layers, no heading, item or Lean declaration removed, added or restated.
- Automatic checks: every check passed at this head. Dependency check output: `depcheck: 52 roadmaps, 233 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: `sorry` the only warning (one theorem, line 45).
- Pull request text: title and description agree with this head. Orbifolds is listed; the bare "moment" → "momentum map" case is stated; "The completed roadmaps are left alone" holds (the pull request now changes nothing outside the roadmap folders it lists); lines past 100 columns are stated (line 1776 is 104).
- Overlap check: read StringOrientation, ImplicitAtlases, HamiltonianReduction; nothing shared (unchanged from the previous review; HamiltonianReduction owns its level restriction and descent and cites this roadmap). The open pull requests that conflict with this one conflict in other folders, not in this one; the description states the order (they go first, the rename is reapplied).

Source independence: 1 passage compared with 0 sources (changed passages only: the changed sentence is ownership bookkeeping citing no source), none shared; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap builds proper étale groupoid presentations of orbifolds, their rational and de Rham comparisons and Yang's triangulation theorem (Yang 1963, proved by Verona 1980), following Moerdijk 2002 and Moerdijk–Pronk 1997/1999; these feed Hamiltonian reduction at locally free levels and Duistermaat–Heckman applications. Rests on the README and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Terminology: the README now says "momentum map" while the pinned Tau Ceti declarations keep `IsMomentMap` and similar names (description, "Unchanged"). Whether prose and Lean names may differ until a library rename is a project decision.
