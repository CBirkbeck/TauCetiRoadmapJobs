# Review of DeligneWeightsAndPurity (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The change repoints the NewtonPolygons citation of §5.13 (its *Needs:* line and the matching supplier-contract heading) from §§0.6–0.7 to §0.1 and §0.6; both sections exist on main and state what §5.13 uses, the dependency check is clean and `Suggested.lean` elaborates. Accepted with one small correction (a bullet of §5.13 still points at "§0.7") and no format note; nothing is left for a human to decide.

## C01 — The slope-data bullet of §5.13 still cites "§0.7's polygon order and canonical interpolation", which the repaired *Needs:* line no longer lists

A reader who follows the bullet (`TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 1336: "compatibility with §0.7's polygon order and canonical interpolation") lands either on this roadmap's own §0.7 or on a NewtonPolygons number that has no heading: NewtonPolygons keeps 0.7 only as a row of its table "Already in the pinned Tau Ceti", and that row ends "the order on the subtype of polygons is §0.1". The canonical interpolation is `TauCeti.linearInterpolate`, an input of NewtonPolygons §0.1, and the order of polygons is the pointwise order stated in §0.1. The pull request repaired the *Needs:* line (line 1360) and the contract heading (line 3512) for exactly this reason and left the bullet behind, so the section now cites one id in its statement and another in its needs.

The smallest change: in that bullet write "compatibility with NewtonPolygons §0.1's polygon order and canonical interpolation". If the partial-sum comparison of slope data is meant as well, name it as the Tau Ceti declaration `TauCeti.FiniteSlopeData.heights_le_heights_iff` (file `TauCeti/Analysis/Convex/Sequence/Order.lean`), which is what the former §0.7 resolves to. For information only, and not for this pull request: the consumer list of NewtonPolygons still reads "DeligneWeightsAndPurity uses §§0.6–0.7 for rational slope data".

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §5.13 slope data in NewtonPolygons §0.6 (start 0, initial height 0, length `r`) | `diag(1,q)`; rank 0; `diag(1,q²)` over `𝔽_(q²)` | slopes `(0,1)`, heights `(0,0,1)`, `⊤` for `k>2`; length 0 gives singleton `{0}`, not `⊤` (NewtonPolygons §0.6 Check agrees); `v(q²)/v(q²)=1`, slopes `0,1` | pass |
| §5.13 *Needs:* NewtonPolygons §0.1 | carrier, order, interpolation | §0.1 defines polygons as convex heights `ℕ → WithTop ℝ`, pointwise order, `TauCeti.linearInterpolate`; one carrier, none built in §5.13 | pass |
| §5.13 *Needs:* NewtonPolygons §0.6 | `Γ = ℚ → ℝ` | `TauCeti.FiniteSlopeData Γ` has `start`, `initialHeight`, `length`, `slope`, `monotone`; §0.6 "Maps" gives the embedding `ℚ → ℝ` | pass |
| §5.13 bullet "§0.7's polygon order" | NewtonPolygons headings | no heading 0.7; table row §0.7 points to §0.1 for the order | C01 |
| §5.13 source | WII (1.10.6) | printed p. 183 (WII line 1804, 1821–1829): `j`-th ordinate is the least valuation of a product of `j` distinct eigenvalues | pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.13 | NewtonPolygons §0.1 | yes, on main (`### 0.1 Convex height functions and existence`) | yes: polygon carrier, its order, canonical interpolation | — |
| 5.13 | NewtonPolygons §0.6 | yes, on main (`### 0.6 Slope presentations and reconstruction`) | yes: finite slope data, heights, maps along `ℚ → ℝ`, singleton at length 0 | — |

- Source locators checked against the text: 1 (WII (1.10.6), p. 183), right. None of the 15 seeded sample targets lies in the changed or affected text (§5.13 and its contract paragraph), so none was rechecked.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `TauCeti.FiniteSlopeData` (`Analysis/Convex/Sequence/SlopeData/Basic.lean`), `TauCeti.FiniteSlopeData.map` (same file), `TauCeti.FiniteSlopeData.heights_le_heights_iff` (`Analysis/Convex/Sequence/Order.lean`), `TauCeti.linearInterpolate` (`Analysis/Convex/Sequence/Interpolation.lean`).
- Cross-roadmap citations resolved: 2 (the table above); NewtonPolygons is unchanged by this pull request and on main. The renamed contract heading's old anchor is linked from no README in the repository.
- Record: the head has all 11 layers of the README at the merge base with their titles; no item, heading id or Lean declaration is removed; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 37 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. NewtonPolygons is on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean` gives 5 `sorry` warnings (lines 83, 97, 112, 155, 180) and no error. The file is unchanged, so the `#check` comparison and the one-tactic probe were not repeated; the one signature lead (a `FiniteDimensional` binder absent from the type of a kernel-valued `def`) is in untouched text and the definition does not need it.
- Pull request text: "20 roadmaps" matches the 20 folders changed; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder; the Newton-polygon citation is the change it names. The regenerated `goals/` lists equal the output of the repository's generator at this head ("Goals in sync: GRH (4206 items), LMFDB (1181 items)").
- Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, WeightsInEtaleCohomology (scope sections; none mentions Newton polygons of Frobenius stalks); nothing shared. The polygon carrier and slope data are owned by NewtonPolygons and cited. The other open pull request that changes this roadmap (the one marking core roadmaps) merges cleanly with this head.
- Source independence: changed passages only; 2 passages compared with 1 source (WII), none shared (the changed lines are citations); arrangement not compared (no layer added, removed or reordered); largest share WII as on main.
- Research link: the roadmap states Deligne's Weil I and Weil II (1974, 1980) with Laumon's Fourier-transform route, and §5.13 is the Newton polygon of Frobenius stalks of Weil II (1.10.6); rests on the README's references and the WII text read.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported three files under `goals/`; they are generated lists, the pull request does not change the generator, and running the repository's generator in its comparing mode at this head reports them in sync, so they are the consequence of the README repairs and no hand edit.

## Source issues

- none

## For the human reviewers

- none
