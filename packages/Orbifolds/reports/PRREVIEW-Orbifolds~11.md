# Review of Orbifolds (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of 81 changed lines since `22651bd`. All of them arrived by merging main (a new §4.10 that takes over the fat–thin paragraph of §4.3, two citation spellings, a progress entry and the generated status); against main the folder still differs only in the two words "moment" → "momentum map" of one ownership paragraph, and the title and description describe that truly. There is no finding, no small correction and no format note. One point is left for a human: prose says "momentum map" while the Lean names keep `IsMomentMap`.

## Previous findings

- The previous report (of `22651bd`) had no finding, no small correction and no format note; nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.10 (new on main, merged in): consumes §4.9's fat–thin and diagonal comparisons for the fat model of §4.3; *Needs:* §4.3, §4.9 | order of needs among §4.3, §4.9, §4.10; unit groupoid of a point | §4.3 *Needs* at head: §1.2, Tau Ceti, AlgebraicTopology §4.7 (no §4.9); §4.9 uses §4.3's carrier; §4.10 after both. Point: nerve constant, fat realization contractible, thin a point, comparison a weak equivalence | no cycle; the moved paragraph is word for word the one §4.3 had, with "of §4.3" added | none |
| §4.9 opening and Layer 4 Dependencies: comparison maps "are used by §4.10" | every mention of §4.3 consuming §4.9 searched | 0 remaining sentences say §4.3 consumes §4.9; lines 1002 and 1359 both name §4.10; EtaleHomotopyTypes §5.x cites "Orbifolds §4.10, with Orbifolds §4.9" | consistent | none |
| §4.1 *Needs:* "SmoothBundlesConnections Layer 2 …, §B3.1 and B4.1" | the three ids opened at this head | `## Layer 2: Associated bundles, frames and square-integrable sections` (B2.1, B2.2 fibre metrics); `### B3.1 Principal connections`; `### B4.1 Curvature and the exterior covariant derivative` | all exist and state what §4.1 uses | none |
| Ownership sentence, "its momentum map, kernel and descent application" (the pull request's own change) | diff against main | 2 insertions, 2 deletions, README lines 1780 and 1786, both prose | as in the previous review | none |
| Headline `isTriangulable_orbitRel_quotient` (§3.1; untouched) | elaboration at this head | one warning, `declaration uses sorry`, line 45 | elaborates | none |

The rows for the untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | SmoothBundlesConnections Layer 2 | yes (B2.1–B2.5) | yes: associated bundles (B2.1), fibre metrics (B2.2) | the spelling "Layer 2" replaces "B2"; same sections |
| §4.1 | SmoothBundlesConnections §B3.1 | yes | yes: affine action of adjoint-valued one-forms, existence of connections by locally finite partitions of unity | |
| §4.1 | SmoothBundlesConnections B4.1 | yes | yes: curvature, Bianchi identity `d_A F = 0`, pullback | |
| §4.3 | AlgebraicTopology §8.8 | yes ("Nonabelian classifying spaces", on main) | yes: the raw bar construction (8.8a), the bar resolution as the chain complex of Eπ and the comparison of `H^n(Bπ; M)` with `groupCohomology` | used only to state the averaging contraction in the native bar conventions; the citing sentence is untouched |
| §4.3 | SmoothBundlesConnections B3.1 | yes | yes: differences of connections are adjoint-valued one-forms | same section as the §4.1 row |
| §4.9 | AlgebraicTopology §§4.7–4.9 | yes (4.7 "Simplicial realizations", 4.8 "Compact generation and the pointed adjunction", 4.9 "Realization of a product of simplicial sets") | yes: realization of a simplicial set as a CW complex (4.7); the coreflection, products `k(X×Y)`, mapping spaces and colimits of compactly generated spaces (4.8); `\|K×L\| ≅ k(\|K\|×\|L\|)` (4.9) | the citing sentences are untouched; only the opening sentence of §4.9 changed |
| §4.9 | AlgebraicTopology §5.1 | yes ("Eilenberg–Zilber and Künneth") | yes: the Alexander–Whitney, shuffle and Eilenberg–Zilber chain homotopy equivalences for singular chains | the bisimplicial version is §4.9's own target, as it says |
| §4.9 | AlgebraicTopology §6.1 | yes ("Direct local-system cochains") | yes: absolute and relative singular cochains with constant coefficients, recorded there as Tau Ceti's, and the local-system cochains built on them | |
| §4.9 | CharacteristicClasses C1.2b | yes ("Bundle and coefficient comparisons, and Čech cohomology") | yes: the counit `\|Sing X\| → X` of `sSetTopAdj` is a weak equivalence, for every space | applied levelwise to `N_pS` |
| §4.10 | (none outside this roadmap) | — | — | needs §4.3 and §4.9 only |

- Source locators checked against the text: 0; no target of the seeded sample lies in a changed passage, and the changed passages cite no source.
- Library declarations opened at the pin: 0 new; no Lean statement or library name changed (`Suggested.lean` is identical to the head of the previous review).
- Cross-roadmap citations resolved at this head: 9 (SmoothBundlesConnections Layer 2, B3.1, B4.1; AlgebraicTopology §8.8, §§4.7–4.9, §5.1, §6.1; CharacteristicClasses C1.2b), plus the inbound citation of §4.10 from EtaleHomotopyTypes.
- Record: against the merge base (`e8d110d`) the folder differs in two words of one paragraph; 7 layers, no heading, item or Lean declaration removed, added or restated. The 81 lines since `22651bd` are main's own text.
- Automatic checks: every check passed at this head. Dependency check output: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`. The pull request changes nothing outside the roadmap folders it lists and the SymplecticGeometry family index.
- Elaboration of `Suggested.lean`: `sorry` the only warning (one theorem, line 45).
- Pull request text, read against this head: the title names the rename; the description lists Orbifolds among the roadmaps revised; "a bare 'moment' that stands for the momentum map" covers the first changed line; "Only comments change in the Suggested.lean files" holds here (the file is unchanged); no heading of this folder is renamed. No sentence is contradicted and no change to this roadmap is left unstated.
- Overlap check: read StringOrientation, ImplicitAtlases, CharacteristicClasses; nothing shared. The one other open pull request that changes this folder (the marking of core roadmaps) merges cleanly with this head.

Source independence: 3 passages compared with 0 sources (changed passages only: §4.10, the §4.9 opening sentence and the Layer 4 Dependencies sentence cite no source and are internal bookkeeping), none shared; arrangement not compared again, since §4.10 is a paragraph moved out of §4.3 and no layer is added, removed or reordered.

Research link: The roadmap builds proper étale groupoid presentations of orbifolds, their rational and de Rham comparisons and Yang's triangulation theorem (Yang 1963, proved by Verona 1980), following Moerdijk 2002 and Moerdijk–Pronk 1997/1999; these feed Hamiltonian reduction at locally free levels and Duistermaat–Heckman applications. Rests on the README and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Terminology: the README now says "momentum map" while the pinned Tau Ceti declarations keep `IsMomentMap` and similar names (description, "Unchanged"). Whether prose and Lean names may differ until a library rename is a project decision.
