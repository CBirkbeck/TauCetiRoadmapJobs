# Review of HeegaardFloer (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 0 lines changed in `TauCetiRoadmap/HeegaardFloer/` since `89f0334`. The one finding of the previous review is repaired: `Completed/AnalyticToricGeometry/README.md` is again identical to `main`'s, so the pull request changes nothing outside the roadmap folders it revises. `Suggested.lean` elaborates with `sorry` as the only warning and the dependency check is clean. No finding, no small correction and no format note; one question of terminology is left for the human reviewers.

## Previous findings

- R01 — repaired: `Completed/AnalyticToricGeometry/README.md` reads "intersection theory, symplectic moment maps, and special deformation retractions are outside the" as on `main`; the diff against `main` outside the pull request's roadmap folders is empty.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.7 (M.7), the renamed sentence at line 1075, CP² factor of `f`, with `df=ι_XΩ` | line `z₁=0`, `w=z₀/z₂`, weight 2, `X=2∂_θ`, `2πω_FS=2r dr∧dθ/(1+r²)²` | `ι_XΩ=−4r dr/(1+r²)²`; `f=−(r²−1)/(r²+1)`, `df=−4r dr/(1+r²)²` | equal | none |
| the same, on a second line | line `z₂=0`, `w=z₀/z₁`, weight 1, `X=∂_θ` | `ι_XΩ=−2r dr/(1+r²)²`; `f=−r²/(1+r²)`, `df=−2r dr/(1+r²)²` | equal | none |
| the same, value at the lower pole `([0:1:0],[1:0])` | `z₀=z₂=0`, `b=0` | first term 0, second `−ε·1`; `f=−ε` | finite, no 0/0 | none |

The rows for the untouched statements stand as in the previous review, of `89f0334`.

- Source locators checked against the text: 0. The folder has no changed passage; no target of the seeded sample is touched.
- Library declarations opened: 0 needed; `README.md` and `Suggested.lean` have an empty diff against `89f0334`.
- The folder's diff against `main` is still the five renamed README lines (1059, 1075, 1092, 1097, 4959); no layer removed, retitled or added against the merge base (9 layers).
- Cross-roadmap citations resolved in the renamed sentences: 1 (ConvexityToric Layer 2 "Morse–Bott and momentum map topology", 2.1 "Momentum components and equivariant perfection", both present at this head, now with their former anchors kept before the headings).
- Files changed outside the folder since `89f0334`: seven, six of them in roadmap folders the pull request revises (anchor lines and wording, each with a review of its own); the seventh restores `Completed/AnalyticToricGeometry/README.md` to `main`'s text.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings, nothing else. Dependency check: `depcheck: 52 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description describe the folder's change (the rename only, HeegaardFloer named, Lean identifiers unchanged), and "The completed roadmaps are left alone" is now true of the head.
- The two tree-wide open pull requests that also touch this roadmap conflict with this one only in `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md` and `TauCetiRoadmap/GeometricQuantization/README.md`, not in this folder; the description states the order (they go first).

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis (scope and ownership as cited from this README); nothing shared is added or moved, since no line of the folder changed.

Source independence: changed passages only: 0 passages changed in the folder, so none compared with the 4 readable sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`); no share or arrangement computed; no layer added, removed or reordered.

Research link: The roadmap builds Morse, Lagrangian Floer and holomorphic Heegaard Floer homology toward the invariants of Ozsváth–Szabó (2001) and the handleslide invariance of Perutz (2008), with the grid and nice-diagram comparisons of Manolescu–Ozsváth–Sarkar; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed passages. The sources recorded as uncertified (`witten1982`, `helffer-sjostrand1985`, `fhs1995`, `oh1996`) are cited only in untouched text.

Automatic checks set aside as false positives: the scan for names the project no longer cites as suppliers flagged three mentions of HamiltonianSystems (lines 56, 2559, 4964), all in untouched text and all naming it as a consumer of this roadmap, never as a supplier.

## Source issues

- none

## For the human reviewers

- **Terminology.** The change is a choice of term ("momentum map" for "moment map"); Lean names such as `IsMomentMap` in the pinned Tau Ceti keep the older word, as the description states.
