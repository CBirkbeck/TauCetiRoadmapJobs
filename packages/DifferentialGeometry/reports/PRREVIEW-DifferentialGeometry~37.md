# Review of DifferentialGeometry (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `992c940`. The one changed line in *Downstream consumers* replaces KhovanovHomology with LinkDiagrams as the consumer of 2, 3.2, 3.3 and 3.5. That is right: at this head KhovanovHomology no longer cites DifferentialGeometry, and LinkDiagrams cites exactly those sections. Accepted with three small corrections and no findings. The new entry repeats the old one's omission of Layer 5 and of Layer 3 as a whole. Separately, two consumers on main are missing from untouched text. The conflicting draft #334 has no stated order relative to this pull request. Nothing is left for a human to decide on this folder.

## C01 — The new LinkDiagrams entry leaves out the boundary orientation of Layer 5 and the general Layer 3 citation, both of which LinkDiagrams consumes

Anyone who later changes 5.1 and reads this list to find the roadmaps affected will miss LinkDiagrams. The *Needs:* line of LinkDiagrams §3.1 (its README, line 661) reads "DifferentialGeometry Layer 2 (orientations) and Layer 5 (boundary orientation)". The *Needs:* line of its §2.4 (line 486) cites "DifferentialGeometry Layer 3", and its `### From TauCetiRoadmap.DifferentialGeometry` contract (line 895) lists Layer 5 next to Layer 2 and §§3.2, 3.3, 3.5. The old KhovanovHomology entry had the same gap, since KhovanovHomology on main cited Layer 5 in its 7.1. The fix is to the changed line (README line 3229), which could read `**LinkDiagrams** (2, 3 with 3.2, 3.3, 3.5, and 5.1's boundary orientation)`.

## C02 — Untouched text: README, *Downstream consumers* (lines 3168–3233), omits two consumers that are on main

KnottedSurfaceMovies takes Layer 2 (orientations) for its §1.2; see its README on main, line 717, and at this head, line 727. SurfacesInFourManifolds takes Layer 3 (flows), 5.1 (boundary orientations) and 5.5b (faces); see its README on main, lines 323, 1098 and 1151. Neither roadmap is named anywhere in this README. This pull request did not cause the omission, so it belongs in a separate pull request: one bullet for each roadmap, or one more clause under "Orientations and the degree" and "Flows".

## C03 — The open draft #334 also changes this folder, its head conflicts with this one, and the description says nothing about the order

#334 replaces this README, 3277 lines long, with a 483-line draft, and also changes `Suggested.lean`. Its conflict is with main's text as a whole, not with this one-line change. Whichever merges first, #334 is the one that has to be rebased. A sentence in the description saying so would settle the order.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Changed line 3229: LinkDiagrams consumes 2, 3.2, 3.3, 3.5 | every DifferentialGeometry citation in the LinkDiagrams README at this head | Layer 2 at lines 622, 661, 723, 754, 895; §§3.2/3.3/3.5 at 510, 622, 686, 696, 897; Layer 3 at 486; Layer 5 at 661, 754, 897 | listed ids are all used; Layers 3 and 5 are missing | C01 |
| Removal of the KhovanovHomology entry | KhovanovHomology README and `Suggested.lean`, at the base and at this head | base: 12 citations of DifferentialGeometry; head: 0 | removal correct | none |
| 3.5 time-dependent flow, cited (`timeDependentFlowOf X s t x`, initial time first) | `M = ℝ`, `X(t, x) = t`, flow from `(s, x)` | direct solution `x + (t² − s²)/2`; flow of `(1, X)` for time `t − s` from `(s, x)`: `x + s(t − s) + (t − s)²/2 = x + (t² − s²)/2` | agrees with the Tau Ceti definition `(flowOf (suspension) (t − s) (s, x)).2` | none |
| 3.2 maximal flow: openness and group law, cited | `M = ℝ`, `v = x²` | domain `{(t, x) : tx < 1}`, which is open; `φ_s(φ_t x) = x/(1 − (s + t)x) = φ_{s+t}(x)` | holds | none |
| 3.3 compactly supported fields are complete, cited | `v = x²` (not compactly supported) against `φ·x²` with a bump `φ` | `x₀/(1 − t x₀)` escapes at `t = 1/x₀`, so `v` is not complete; `φ·x²` is bounded with compact support, so it is complete | the compact-support hypothesis is needed and is present in `isCompleteVectorField_of_isCompact_of_eq_zero_off` | none |
| 5.1 outward-first boundary orientation (affected by C01) | half-space `x₀ ≥ 0` with `n ≥ 1`; the interval `[a, b]` | outward is `−e₀`, and `det(−e₀, e₁, …, eₙ) = −1`, so the induced orientation is minus the standard one; on the interval, `+` at `b` and `−` at `a` | agrees with `orientationAt_boundaryOrientation_model` and the interval lemmas | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Downstream consumers*, line 3229 | LinkDiagrams (as consumer of 2, 3.2, 3.3, 3.5) | yes, at this head; its §§2.4–2.5 and 3.1–3.3 | yes for the listed ids | also uses Layers 3 and 5 (C01) |

- Previous review (of a different pull request, at `da2fad0`): no findings, corrections or notes, so nothing needed repairing. Its report had no `Scope:` line, so the scope check was redone: the change adds no section, target or source, which makes it a correction that passes without more. The four tests otherwise: the field is differential geometry; the sources are refereed books (below); no cited author or repository owner matches the pull request's author; the roadmap's lowest rungs are Tau Ceti declarations already at the pin.
- Record check against the merge base: no layer, heading, item or Lean declaration removed, renamed or added. `Suggested.lean` is unchanged.
- Library declarations opened at the pin: `TauCeti.timeDependentFlowOf` (`Flow/TimeDependent.lean`), `TauCeti.orientationAt_boundaryOrientation_model` (`Boundary/InducedOrientation.lean`), `TauCeti.isCompleteVectorField_of_isCompact_of_eq_zero_off` (`Flow/Complete.lean`).
- Cross-roadmap citations resolved: the LinkDiagrams and KhovanovHomology READMEs at this head; the KnottedSurfaceMovies and SurfacesInFourManifolds READMEs on main and at this head (C02); this roadmap's README as #334 has it.
- Automatic checks: every check passes on this head. The six Lean-name leads of the citation resolver all lie in untouched text (lines 336, 1061, 1066–1067, 1546, 2474) that the change does not affect, and were not re-examined. Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The changed line names a consumer, not a supplier. No file outside the pull request's named folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives 36 `declaration uses sorry` warnings and nothing else. The file is unchanged, so the earlier one-tactic probe and the signature comparison stand.
- Seeded sample: none of its eight targets falls in the changed line or in text it affects, so they stand as verified earlier. The downstream-use check belongs to a full review and was not repeated.
- Pull request text: the description says that the citations of the moved material are repointed in DifferentialGeometry, and that LinkDiagrams consumes DifferentialGeometry and is consumed by none of its suppliers. Both hold for this folder: DifferentialGeometry mentions LinkDiagrams only in line 3229.

Overlap check: the closest-roadmap lists name DeRhamCohomologyAndDuality, ContactGeometry and SmoothBundlesConnections (main) and RiemannianGeometry (open), whose scope earlier rounds read; this round read LinkDiagrams' ownership (its *Owned elsewhere* list, line 814), the roadmap the change concerns: flows, orientations and boundary orientation stay DifferentialGeometry's, the relative link-diagram adapters are LinkDiagrams'; nothing shared.

Source independence: changed passages only; 0 passages compared, because the one changed line is a list entry of a roadmap name and section numbers and carries no source wording; largest share [Lee], 59 of the 60 bracketed source citations with a locator; contents compared with [Lee]: independent (no layer added, removed or reordered).

Research link: layers 8–10 build the de Rham theorem, Poincaré duality and degree theory (Lee 2013, Ch. 17–18; Bott–Tu 1982, I §5; Milnor 1965, §5), consumed by DeRhamCohomologyAndDuality and HeegaardFloer; the changed line records that LinkDiagrams' isotopy extension (Hirsch, Ch. 8 §1) rests on 3.2–3.5. Rests on this README's References and consumers, and LinkDiagrams §2.5.

Scope: mainstream mathematics — Lee, Introduction to Smooth Manifolds (Springer GTM 218, 2012/2013) and Bott–Tu, Differential Forms in Algebraic Topology (Springer GTM 82, 1982), both verified on Crossref; Tu (Springer GTM 275, 2017) and Milnor (University Press of Virginia, 1965) as cited. The change adds no section, target or source.

## Not verifiable

- [Lee], GTM 218 (Springer): paywalled; earlier rounds read only the front matter. No theorem-level locator falls in the changed line.
- The conflict between #334 and this head is taken from the overlap data. Its cause (the wholesale rewrite) was read from #334's README, but no merge of the two heads was run.

## Source issues

- none

## For the human reviewers

- none
