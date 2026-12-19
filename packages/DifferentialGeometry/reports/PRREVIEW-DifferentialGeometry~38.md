# Review of DifferentialGeometry (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `992c940`. The one changed line, in *Downstream consumers*, names LinkDiagrams where it named KhovanovHomology as the consumer of 2, 3.2, 3.3 and 3.5; it was checked against every citation of DifferentialGeometry in LinkDiagrams and KhovanovHomology at this head, and it is right: KhovanovHomology no longer cites this roadmap and LinkDiagrams cites those sections. Accepted with two small corrections and no finding: the new entry omits Layer 5 and the whole-layer citation of Layer 3 that LinkDiagrams also makes, and, in untouched text, two consumers on main are missing from the list. Nothing is left for a human to decide on this folder.

## C01 — The new LinkDiagrams entry omits the boundary orientation of Layer 5 and the citation of Layer 3 as a whole, both of which LinkDiagrams makes

A reader who changes 5.1 and consults this list for the roadmaps affected will not find LinkDiagrams. The *Needs:* line of LinkDiagrams §3.1 (its README, line 661) reads "DifferentialGeometry Layer 2 (orientations) and Layer 5 (boundary orientation)"; the *Needs:* line of its §2.4 (line 484) cites "DifferentialGeometry Layer 3"; its `### From TauCetiRoadmap.DifferentialGeometry` contract (line 895) lists Layer 5 beside Layer 2 and §§3.2, 3.3, 3.5. The entry it replaces had the same omission (KhovanovHomology at the merge base cited Layer 5 at its line 1852). The changed line (README line 3229) could read `**LinkDiagrams** (2, 3 with 3.2, 3.3, 3.5, and 5.1's boundary orientation)`.

## C02 — Untouched text: README, *Downstream consumers* (lines 3168–3233), omits two consumers that are on main

KnottedSurfaceMovies takes Layer 2 (orientations) for its §1.2 (its README on main, lines 192 and 717; at this head, lines 194 and 727). SurfacesInFourManifolds takes Layer 3 (flows), 5.1 (boundary orientations) and 5.5b (faces) (its README on main, lines 323, 1098, 1140 and 1151). Neither is named anywhere in this README. The change did not cause this; a separate pull request could add a bullet for each, or a clause under "Flows" and under "Orientations and the degree".

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Changed line 3229: LinkDiagrams consumes 2, 3.2, 3.3, 3.5 | every citation of DifferentialGeometry in the LinkDiagrams README at this head (12 lines) | Layer 2 at 622, 661, 723, 754, 895; §§3.2, 3.3, 3.5 at 490, 510, 622, 686, 696, 754, 897; Layer 3 at 484; Layer 5 at 661, 754, 897 | every listed id is used; Layers 3 and 5 unlisted | C01 |
| Removal of the KhovanovHomology entry | KhovanovHomology README and `Suggested.lean`, merge base and head | merge base: 12 lines of the README cite DifferentialGeometry; head: 0 in either file | removal right | none |
| 3.5 time-dependent flow (cited by the entry), initial time first | `M = ℝ`, `X(t, x) = t`, start `(s, x)` | direct: `x + (t² − s²)/2`; suspension `(1, X)` run for `t − s` from `(s, x)`: `x + s(t − s) + (t − s)²/2`, the same | agrees with the body of `TauCeti.timeDependentFlowOf`, `(flowOf (suspension) (t − s) (s, x)).2` | none |
| 3.2 maximal flow: open domain and group law (cited) | `M = ℝ`, `v(x) = x²` | `φ_t(x) = x/(1 − tx)` on `{tx < 1}`, open; `φ_s(φ_t x) = x/(1 − (s + t)x)` | holds | none |
| 3.3 completeness for compact support (cited) | `v = x²` against `ψ·x²`, `ψ` a bump | `x₀/(1 − t x₀)` leaves every compact set as `t → 1/x₀`: not complete; `ψ·x²` vanishes off a compact set: complete | the hypothesis is needed and is in `TauCeti.isCompleteVectorField_of_isCompact_of_eq_zero_off` | none |
| 5.1 outward-first boundary orientation (C01) | half-space `x₀ ≥ 0`; interval `[a, b]` | outward `−e₀`: `det(−e₀, e₁, …, eₙ) = −1`, so the boundary gets minus the standard orientation; on `[a, b]`, `+` at `b`, `−` at `a` | consistent with Stokes on `[a, b]`: `∫ df = f(b) − f(a)` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Downstream consumers*, line 3229 | LinkDiagrams, as consumer of 2, 3.2, 3.3, 3.5 | yes, at this head (its §§2.4–2.5, 3.1–3.3) | yes for the listed ids | it also uses Layers 3 and 5 (C01) |

- Earlier review of this head: no finding to repair. Its two corrections on the consumer list stand (C01, C02). Its third, that the description gives no order against #334, is dropped: the description's merge-order paragraph lists `DifferentialGeometry` as also changed by #334 and says that whichever merges second is rebased on the first.
- Record against the merge base: no layer, heading, item or Lean declaration removed, renamed or added; `Suggested.lean` is unchanged.
- Library declarations opened at the pin: `TauCeti.timeDependentFlowOf` (`Geometry/Manifold/Flow/TimeDependent.lean`), `TauCeti.isCompleteVectorField_of_isCompact_of_eq_zero_off` (`Geometry/Manifold/Flow/Complete.lean`), `TauCeti.orientationAt_boundaryOrientation_model` (`Geometry/Manifold/Boundary/InducedOrientation.lean`).
- Cross-roadmap citations resolved: LinkDiagrams, KhovanovHomology, DiagrammaticCoherence (still cites §§3.2, 3.3, 3.5, 10.2, as line 3228 says), KnottedSurfaceMovies and SurfacesInFourManifolds at this head; the last two on main as well.
- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`. The changed line names a consumer, not a supplier. No file changes outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 36 `declaration uses sorry` warnings and nothing else. The file is unchanged, so no one-tactic probe or signature comparison was repeated.
- Seeded sample: none of its eight targets lies in the changed line or in text it affects; not re-read this round. The downstream-use check is part of a full review and was not made.
- Pull request text: "The lists of consumers in DifferentialGeometry and GeometricTopology now name LinkDiagrams where they named KhovanovHomology" holds for this folder (line 3229, the README's only mention of LinkDiagrams); the description states that it revises roadmaps on main and that KhovanovHomology drops its DifferentialGeometry contract, which the head confirms.

Overlap check: read DeRhamCohomologyAndDuality, RiemannianGeometry and ContactGeometry by name only (the change adds no object, so none can be newly shared); read LinkDiagrams' *Owned elsewhere* entry for this roadmap (its README, line 814): orientations, flows and boundary orientation stay DifferentialGeometry's, the relative link-diagram adapters are LinkDiagrams'; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the one changed line is a roadmap's name with section numbers and carries no source wording; largest share [Lee], 59 of 61 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: layers 8–10 reach the de Rham theorem, Poincaré duality and degree theory (Lee 2013; Bott–Tu 1982, Ch. I §5; Milnor 1965, §5), consumed by DeRhamCohomologyAndDuality and HeegaardFloer; the changed line records that LinkDiagrams' relative ambient extension rests on the flows of 3.2–3.5. Rests on this README's References and consumer list, and LinkDiagrams §2.5.

Scope: mainstream mathematics — Lee, Introduction to Smooth Manifolds (Springer GTM 218, 2012/2013) and Bott–Tu, Differential Forms in Algebraic Topology (Springer GTM 82, 1982), both verified on Crossref; Tu (Springer GTM 275, 2017) and Milnor (University Press of Virginia, 1965) as cited. The change adds no section, target or source.

## Not verifiable

- [Lee], GTM 218 (Springer): paywalled, not read. No theorem-level locator lies in the changed line.
- That the head of #334 conflicts with this one in this folder is taken from the overlap data; no trial merge was run.

## Source issues

- none

## For the human reviewers

- none
